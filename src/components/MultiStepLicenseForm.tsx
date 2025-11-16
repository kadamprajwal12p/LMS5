import React, { useState, useEffect } from 'react';
import { X } from 'lucide-react';
import { getApiBaseUrl } from '../utils/api';

interface MultiStepLicenseFormProps {
  isOpen: boolean;
  onClose: () => void;
  onSuccess: () => void;
}

function MultiStepLicenseForm({ isOpen, onClose, onSuccess }: MultiStepLicenseFormProps) {
  // Form state - simplified for single step
  const [clients, setClients] = useState<any[]>([]);
  const [vendors, setVendors] = useState<any[]>([]);
  const [selectedClientId, setSelectedClientId] = useState('');
  const [selectedVendorId, setSelectedVendorId] = useState('');
  const [invoiceNo, setInvoiceNo] = useState('');
  const [toolName, setToolName] = useState('');
  const [costPerUser, setCostPerUser] = useState('');
  const [quantity, setQuantity] = useState('1');
  const [purchaseDate, setPurchaseDate] = useState(new Date().toISOString().split('T')[0]);
  const [expirationDate, setExpirationDate] = useState('');
  
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  // Fetch clients and vendors when form opens
  useEffect(() => {
    const fetchData = async () => {
      try {
        // Fetch clients
        const clientsResponse = await fetch(`${getApiBaseUrl()}/clients`);
        const clientsResult = await clientsResponse.json();
        if (clientsResult.success) {
          setClients(clientsResult.data || []);
        }

        // Fetch vendors
        const vendorsResponse = await fetch(`${getApiBaseUrl()}/vendors`);
        const vendorsResult = await vendorsResponse.json();
        if (vendorsResult.success) {
          setVendors(vendorsResult.data || []);
        }
      } catch (err) {
        console.error('Failed to fetch data:', err);
      }
    };

    if (isOpen) {
      fetchData();
    }
  }, [isOpen]);

  // Calculate Amount (Cost × Quantity)
  const calculateAmount = () => {
    const cost = parseFloat(costPerUser) || 0;
    const qty = parseInt(quantity) || 0;
    return cost * qty;
  };

  // Calculate GST Amount (18% of Amount)
  const calculateGSTAmount = () => {
    return calculateAmount() * 0.18;
  };

  // Calculate Total (Amount + GST)
  const calculateTotal = () => {
    return calculateAmount() + calculateGSTAmount();
  };

  const resetForm = () => {
    setSelectedClientId('');
    setSelectedVendorId('');
    setInvoiceNo('');
    setToolName('');
    setCostPerUser('');
    setQuantity('1');
    setPurchaseDate(new Date().toISOString().split('T')[0]);
    setExpirationDate('');
    setError(null);
  };

  useEffect(() => {
    if (!isOpen) {
      resetForm();
    }
  }, [isOpen]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);

    // Validation
    if (!selectedVendorId) {
      setError('Please select a vendor');
      return;
    }
    if (!toolName.trim()) {
      setError('Item Name is required');
      return;
    }
    if (!costPerUser || parseFloat(costPerUser) <= 0) {
      setError('Cost is required and must be greater than 0');
      return;
    }
    if (!quantity || parseInt(quantity) <= 0) {
      setError('Quantity is required and must be greater than 0');
      return;
    }
    if (!purchaseDate) {
      setError('Purchase Date is required');
      return;
    }
    if (!expirationDate) {
      setError('Expiration Date is required');
      return;
    }

    setLoading(true);

    try {
      // Get selected vendor name
      const selectedVendor = vendors.find(v => String(v.id) === selectedVendorId);
      const vendorName = selectedVendor?.name || '';

      // Calculate totals in INR
      const amount = calculateAmount();
      const gstAmount = calculateGSTAmount();
      const total = calculateTotal();

      // Create license
      const licenseData = {
        client_id: selectedClientId || null,
        vendor_id: selectedVendorId,
        vendor: vendorName,
        invoice_no: invoiceNo.trim() || null,
        tool_name: toolName.trim(),
        make: null,
        model: null,
        version: null,
        cost_per_user: parseFloat(costPerUser),
        quantity: parseInt(quantity),
        total_cost: total,
        total_cost_inr: total,
        purchase_date: purchaseDate,
        expiration_date: expirationDate,
        currency_code: 'INR',
        original_amount: amount
      };

      const licenseResponse = await fetch(`${getApiBaseUrl()}/licenses`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify(licenseData),
      });
      
      const licenseResult = await licenseResponse.json();
      
      if (!licenseResult.success) {
        throw new Error(licenseResult.error || 'Failed to create license purchase');
      }

      onSuccess();
      onClose();
      resetForm();
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Failed to create license purchase');
    } finally {
      setLoading(false);
    }
  };

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div className="bg-white dark:bg-dark-800 rounded-2xl shadow-2xl p-8 w-full max-w-3xl max-h-[90vh] overflow-y-auto">
        <div className="flex justify-between items-start mb-8">
          <h2 className="text-2xl font-bold text-gray-900 dark:text-white">
            Purchase License
          </h2>
          <button 
            onClick={onClose} 
            className="text-gray-400 hover:text-gray-600 dark:hover:text-gray-300 transition-colors p-2 rounded-lg hover:bg-gray-100 dark:hover:bg-dark-700" 
            aria-label="Close modal"
          >
            <X className="h-6 w-6" />
          </button>
        </div>

        {error && (
          <div className="bg-red-50 dark:bg-red-900/20 text-red-700 dark:text-red-400 p-3 rounded-md mb-6">
            {error}
          </div>
        )}

        <form onSubmit={handleSubmit} className="space-y-6">
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50 dark:from-dark-700 dark:to-dark-700 rounded-xl p-6 border border-blue-100 dark:border-dark-600 space-y-5">
            <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
              <div>
                <label htmlFor="clientId" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Client (Optional)
                </label>
                <select
                  id="clientId"
                  value={selectedClientId}
                  onChange={(e) => setSelectedClientId(e.target.value)}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                >
                  <option value="">Select a client</option>
                  {clients && clients.length > 0 && clients.map((client) => (
                    <option key={client.id} value={client.id}>
                      {client.name}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label htmlFor="vendorId" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Vendor <span className="text-red-500">*</span>
                </label>
                <select
                  id="vendorId"
                  value={selectedVendorId}
                  onChange={(e) => setSelectedVendorId(e.target.value)}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                  required
                >
                  <option value="">Select a vendor</option>
                  {vendors && vendors.length > 0 && vendors.map((vendor) => (
                    <option key={vendor.id} value={vendor.id}>
                      {vendor.name}
                    </option>
                  ))}
                </select>
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
              <div>
                <label htmlFor="invoiceNo" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Invoice Number (Optional)
                </label>
                <input
                  id="invoiceNo"
                  type="text"
                  value={invoiceNo}
                  onChange={(e) => setInvoiceNo(e.target.value)}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                  placeholder="Enter invoice number"
                />
              </div>

              <div>
                <label htmlFor="toolName" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Item Name <span className="text-red-500">*</span>
                </label>
                <input
                  id="toolName"
                  type="text"
                  value={toolName}
                  onChange={(e) => setToolName(e.target.value)}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                  placeholder="Enter item name"
                  required
                />
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
              <div>
                <label htmlFor="costPerUser" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Cost (INR) <span className="text-red-500">*</span>
                </label>
                <div className="relative">
                  <span className="absolute left-4 top-1/2 transform -translate-y-1/2 text-gray-500 dark:text-gray-400 text-sm font-semibold pointer-events-none">
                    ₹
                  </span>
                  <input
                    id="costPerUser"
                    type="number"
                    step="0.01"
                    min="0"
                    value={costPerUser}
                    onChange={(e) => setCostPerUser(e.target.value)}
                    className="pl-10 block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                    placeholder="0.00"
                    required
                  />
                </div>
              </div>

              <div>
                <label htmlFor="quantity" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Quantity <span className="text-red-500">*</span>
                </label>
                <input
                  id="quantity"
                  type="number"
                  min="1"
                  value={quantity}
                  onChange={(e) => setQuantity(e.target.value)}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                  placeholder="1"
                  required
                />
              </div>
            </div>

            <div className="grid grid-cols-1 md:grid-cols-2 gap-5">
              <div>
                <label htmlFor="purchaseDate" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Purchase Date <span className="text-red-500">*</span>
                </label>
                <input
                  id="purchaseDate"
                  type="date"
                  value={purchaseDate}
                  onChange={(e) => {
                    setPurchaseDate(e.target.value);
                    const newPurchaseDate = new Date(e.target.value);
                    const currentExpiration = new Date(expirationDate);
                    if (currentExpiration < newPurchaseDate) {
                      setExpirationDate('');
                    }
                  }}
                  max={new Date().toISOString().split('T')[0]}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                  required
                />
              </div>

              <div>
                <label htmlFor="expirationDate" className="block text-sm font-semibold text-gray-700 dark:text-gray-200 mb-2">
                  Expiration Date <span className="text-red-500">*</span>
                </label>
                <input
                  id="expirationDate"
                  type="date"
                  value={expirationDate}
                  onChange={(e) => setExpirationDate(e.target.value)}
                  min={purchaseDate}
                  className="block w-full rounded-xl border-2 border-gray-200 dark:border-dark-600 bg-white dark:bg-dark-800 px-4 py-3 text-gray-900 dark:text-gray-100 focus:border-blue-500 dark:focus:border-blue-400 focus:ring-4 focus:ring-blue-500/10 dark:focus:ring-blue-400/20 transition-all"
                  required
                />
              </div>
            </div>

            {/* Calculation Summary */}
            <div className="bg-white dark:bg-dark-800 p-5 rounded-xl border-2 border-blue-200 dark:border-blue-800 space-y-3">
              <div className="flex justify-between items-center text-sm">
                <span className="font-medium text-gray-700 dark:text-gray-300">Amount:</span>
                <span className="font-semibold text-gray-900 dark:text-gray-100">
                  ₹{calculateAmount().toLocaleString('en-IN', {minimumFractionDigits: 2, maximumFractionDigits: 2})}
                </span>
              </div>
              <div className="flex justify-between items-center text-sm">
                <span className="font-medium text-gray-700 dark:text-gray-300">GST Amount (18%):</span>
                <span className="font-semibold text-gray-900 dark:text-gray-100">
                  ₹{calculateGSTAmount().toLocaleString('en-IN', {minimumFractionDigits: 2, maximumFractionDigits: 2})}
                </span>
              </div>
              <div className="flex justify-between items-center pt-3 border-t-2 border-blue-300 dark:border-blue-700">
                <span className="text-lg font-bold text-gray-900 dark:text-white">Total Amount:</span>
                <span className="text-xl font-bold text-blue-600 dark:text-blue-400">
                  ₹{calculateTotal().toLocaleString('en-IN', {minimumFractionDigits: 2, maximumFractionDigits: 2})}
                </span>
              </div>
            </div>
          </div>

          <div className="flex justify-end gap-3 pt-4 border-t border-gray-200 dark:border-dark-600">
            <button
              type="button"
              onClick={onClose}
              className="px-6 py-3 rounded-xl bg-gray-200 dark:bg-gray-600 text-gray-700 dark:text-gray-200 font-semibold hover:bg-gray-300 dark:hover:bg-gray-500 transition-all"
            >
              Cancel
            </button>
            <button
              type="submit"
              disabled={loading}
              className="px-8 py-3 rounded-xl bg-gradient-to-r from-blue-600 to-blue-700 dark:from-blue-500 dark:to-blue-600 text-white font-semibold hover:from-blue-700 hover:to-blue-800 dark:hover:from-blue-600 dark:hover:to-blue-700 disabled:opacity-50 disabled:cursor-not-allowed transition-all shadow-lg shadow-blue-500/30 hover:shadow-xl hover:shadow-blue-500/40"
            >
              {loading ? 'Creating...' : 'Create Purchase'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}

export default MultiStepLicenseForm;
