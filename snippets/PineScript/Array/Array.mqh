// Array v1.13
#include <PineScript/Array/IArray.mqh>
#include <PineScript/Array/LineArray.mqh>
#include <PineScript/Array/LabelArray.mqh>
#include <PineScript/Array/IntArray.mqh>
#include <PineScript/Array/BoolArray.mqh>
#include <PineScript/Array/FloatArray.mqh>
#include <PineScript/Array/BoxArray.mqh>
#include <PineScript/Array/LineFillArray.mqh>
#include <PineScript/Array/StringArray.mqh>
#include <PineScript/Array/ColorArray.mqh>
#include <PineScript/Array/CustomTypeArray.mqh>
#include <PineScript/Array/SimpleTypeArray.mqh>

class Array
{
public:
   template <typename ARRAY_TYPE, typename VALUE_TYPE>
   static void Unshift(ARRAY_TYPE array, VALUE_TYPE value) { if (array == NULL) { return; } array.Unshift(value); }
   
   static double Avg(ISimpleTypeArray<double>* array)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      return Sum(array) / array.Size();
   }
   static double Avg(ISimpleTypeArray<int>* array)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      return Sum(array) / array.Size();
   }
   static double Sum(ISimpleTypeArray<double>* array)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      double sum = array.Get(0);
      for (int i = 1; i < array.Size(); ++i)
      {
         sum += array.Get(i);
      }
      return sum;
   }
   static int Sum(ISimpleTypeArray<int>* array)
   {
      if (array == NULL || array.Size() == 0)
      {
         return INT_MIN;
      }
      int sum = array.Get(0);
      for (int i = 1; i < array.Size(); ++i)
      {
         sum += array.Get(i);
      }
      return sum;
   }
   
   static double Min(ISimpleTypeArray<double>* array, int nth)
   {
      if (array == NULL || array.Size() == 0 || nth != 0)
      {
         return EMPTY_VALUE;
      }
      double minVal = array.Get(0);
      for (int i = 1; i < array.Size(); ++i)
      {
         double val = array.Get(i);
         if (minVal > val)
         {
            minVal = val;
         }
      }
      return minVal;
   }
   static int Min(ISimpleTypeArray<int>* array, int nth)
   {
      if (array == NULL || array.Size() == 0 || nth != 0)
      {
         return INT_MIN;
      }
      int minVal = array.Get(0);
      for (int i = 1; i < array.Size(); ++i)
      {
         int val = array.Get(i);
         if (minVal > val)
         {
            minVal = val;
         }
      }
      return minVal;
   }
   static double Max(ISimpleTypeArray<double>* array, int nth)
   {
      if (array == NULL || array.Size() == 0 || nth != 0)
      {
         return EMPTY_VALUE;
      }
      double maxVal = array.Get(0);
      for (int i = 1; i < array.Size(); ++i)
      {
         double val = array.Get(i);
         if (maxVal < val)
         {
            maxVal = val;
         }
      }
      return maxVal;
   }
   static int Max(ISimpleTypeArray<int>* array, int nth)
   {
      if (array == NULL || array.Size() == 0 || nth != 0)
      {
         return INT_MIN;
      }
      int maxVal = array.Get(0);
      for (int i = 1; i < array.Size(); ++i)
      {
         int val = array.Get(i);
         if (maxVal < val)
         {
            maxVal = val;
         }
      }
      return maxVal;
   }
   template <typename DUMMY_TYPE, typename ARRAY_TYPE>
   static int Size(ARRAY_TYPE array, int defaultValue) { if (array == NULL) { return INT_MIN;} return array.Size(); }

   template <typename ARRAY_TYPE>
   static void Clear(ARRAY_TYPE array) { if (array == NULL) { return;} array.Clear(); }

   template <typename RETURN_TYPE, typename ARRAY_TYPE, typename VALUE_TYPE>
   static RETURN_TYPE IndexOf(ARRAY_TYPE array, VALUE_TYPE value, RETURN_TYPE notFoundValue)
   {
      if (array == NULL)
      {
         return notFoundValue;
      }
      int n = array.Size();
      for (int i = 0; i < n; ++i)
      {
         if (array.Get(i) == value)
         {
            return (RETURN_TYPE)i;
         }
      }
      return notFoundValue;
   }

   template <typename VALUE_TYPE, typename ARRAY_TYPE>
   static VALUE_TYPE Shift(ARRAY_TYPE array, VALUE_TYPE emptyValue) { if (array == NULL) { return emptyValue; } return array.Shift(); }

   template <typename ARRAY_TYPE, typename VALUE_TYPE>
   static void Push(ARRAY_TYPE array, VALUE_TYPE value) { if (array == NULL) { return; } array.Push(value); }
   template <typename VALUE_TYPE, typename ARRAY_TYPE>
   static VALUE_TYPE First(ARRAY_TYPE array, VALUE_TYPE defaultValue)
   {
      if (array == NULL || array.Size() == 0) { return defaultValue; } 
      return array.Get(0);
   }
   template <typename VALUE_TYPE, typename ARRAY_TYPE>
   static VALUE_TYPE Last(ARRAY_TYPE array, VALUE_TYPE defaultValue)
   {
      if (array == NULL || array.Size() == 0) { return defaultValue; } 
      return array.Get(array.Size() - 1);
   }
   
   template <typename VALUE_TYPE, typename ARRAY_TYPE>
   static VALUE_TYPE Pop(ARRAY_TYPE array, VALUE_TYPE emptyValue) { if (array == NULL) { return emptyValue; } return array.Pop(); }

   template <typename RETURN_TYPE, typename ARRAY_TYPE, typename DUMMY_TYPE>
   static RETURN_TYPE Get(ARRAY_TYPE array, int index, RETURN_TYPE emptyValue) { if (array == NULL) { return emptyValue; } return array.Get(index); }
   
   template <typename ARRAY_TYPE, typename DUMMY_TYPE, typename VALUE_TYPE>
   static void Set(ARRAY_TYPE array, int index, VALUE_TYPE value) { if (array == NULL) { return; } array.Set(index, value); }

   template <typename ARRAY_TYPE, typename VALUE_TYPE, typename DUMMY_TYPE1, typename DUMMY_TYPE2>
   static void Fill(ARRAY_TYPE array, VALUE_TYPE value, int index_from, int index_to)
   {
      if (array == NULL) { return; }
      int to = index_to;
      if (to == INT_MIN) { to = array.Size() - 1; }
      for (int i = index_from; i <= to; ++i)
      {
         array.Set(i, value);
      }
   }

   template <typename RETURN_TYPE, typename ARRAY_TYPE, typename DUMMY_TYPE>
   static RETURN_TYPE Remove(ARRAY_TYPE array, int index, RETURN_TYPE emptyValue) { if (array == NULL) { return emptyValue; } return array.Remove(index); }
   
   template <typename RETURN_TYPE, typename ARRAY_TYPE, typename VALUE_TYPE>
   static RETURN_TYPE Includes(ARRAY_TYPE array, VALUE_TYPE value, RETURN_TYPE emptyValue)
   {
      if (array == NULL) { return emptyValue; }
      return array.Includes(value);
   }

   template <typename RETURN_TYPE, typename ARRAY_TYPE, typename DUMMY_TYPE>
   static ARRAY_TYPE PercentRank(ISimpleTypeArray<ARRAY_TYPE>* array) { if (array == NULL) { return -1; } return array.PercentRank(index); }

   template<typename TYPE>
   static double StdevImpl(ISimpleTypeArray<TYPE>* array, bool biased, TYPE emptyValue)
   {
      if (array == NULL)
      {
         return emptyValue;
      }
      int size = array.Size();
      if (size == 0)
      {
         return emptyValue;
      }
      if (!biased && size < 2)
      {
         return emptyValue;
      }
      double sum = 0;
      double ssum = 0;
      for (int i = 0; i < size; i++)
      {
         double v = (double)array.Get(i);
         sum += v;
         ssum += v * v;
      }
      double num = size * ssum - sum * sum;
      if (num < 0)
      {
         num = 0;
      }
      double denom = biased ? (double)size * (double)size : (double)size * (double)(size - 1);
      return MathSqrt(num / denom);
   }
   template<typename TYPE>
   static double StdevImpl(ISimpleTypeArray<TYPE>* array, TYPE emptyValue)
   {
      return StdevImpl(array, false, emptyValue);
   }
   static double Stdev(ISimpleTypeArray<int>* array, bool biased) { return StdevImpl<int>(array, biased, INT_MIN); }
   static double Stdev(ISimpleTypeArray<double>* array, bool biased) { return StdevImpl<double>(array, biased, EMPTY_VALUE); }
   static double Stdev(ISimpleTypeArray<int>* array) { return StdevImpl<int>(array, INT_MIN); }
   static double Stdev(ISimpleTypeArray<double>* array) { return StdevImpl<double>(array, EMPTY_VALUE); }
   
   template <typename ARRAY_TYPE, typename DUMMY_TYPE>
   static ARRAY_TYPE Copy(ARRAY_TYPE array, ARRAY_TYPE emptyValue) { if (array == NULL) { return emptyValue; } return array.Copy(); }

   template <typename ARRAY_TYPE, typename DUMMY_TYPE1, typename DUMMY_TYPE2>
   static ARRAY_TYPE Concat(ARRAY_TYPE id1, ARRAY_TYPE id2, ARRAY_TYPE emptyValue)
   {
      if (id1 == NULL)
      {
         return emptyValue;
      }
      if (id2 == NULL)
      {
         return id1;
      }
      int count = id2.Size();
      for (int i = 0; i < count; ++i)
      {
         id1.Push(id2.Get(i));
      }
      return id1;
   }

   template <typename ARRAY_TYPE, typename DUMMY_TYPE1, typename DUMMY_TYPE2, typename DUMMY_TYPE3>
   static ARRAY_TYPE Slice(ARRAY_TYPE array, int from, int to, ARRAY_TYPE emptyValue) { if (array == NULL) { return emptyValue; } return array.Slice(from, to); }

   template <typename ARRAY_TYPE, typename DUMMY_TYPE1>
   static void Sort(ARRAY_TYPE array, string order) { if (array == NULL) { return; } array.Sort(order == "ascending"); }

   static ITArray<int> *SortIndices(ITArray<string> *arr, string order)
   {
      if (arr == NULL)
      {
         return new IntArray(0, 0);
      }
      const int n = Array::Size<int, ITArray<string> *>(arr, INT_MIN);
      ITArray<int> *result = new IntArray(0, 0);
      int idx[];
      ArrayResize(idx, n);
      for (int i = 0; i < n; i++)
         idx[i] = i;
      const bool asc = (order != "descending");
      for (int i = 0; i < n; i++)
         for (int j = i + 1; j < n; j++)
         {
            const string vi = Array::Get<string, ITArray<string> *, int>(arr, idx[i], "");
            const string vj = Array::Get<string, ITArray<string> *, int>(arr, idx[j], "");
            const bool swap = asc ? (StringCompare(vi, vj) > 0) : (StringCompare(vi, vj) < 0);
            if (swap)
            {
               const int t = idx[i];
               idx[i] = idx[j];
               idx[j] = t;
            }
         }
      for (int i = 0; i < n; i++)
         Array::Push<ITArray<int> *, int>(result, idx[i]);
      return result;
   }

   static ITArray<int> *SortIndices(ITArray<int> *arr, string order)
   {
      if (arr == NULL)
      {
         return new IntArray(0, 0);
      }
      const int n = Array::Size<int, ITArray<int> *>(arr, INT_MIN);
      ITArray<int> *result = new IntArray(0, 0);
      int idx[];
      ArrayResize(idx, n);
      for (int i = 0; i < n; i++)
         idx[i] = i;
      const bool asc = (order != "descending");
      for (int i = 0; i < n; i++)
         for (int j = i + 1; j < n; j++)
         {
            const int vi = Array::Get<int, ITArray<int> *, int>(arr, idx[i], INT_MIN);
            const int vj = Array::Get<int, ITArray<int> *, int>(arr, idx[j], INT_MIN);
            const bool swap = asc ? (vi > vj) : (vi < vj);
            if (swap)
            {
               const int t = idx[i];
               idx[i] = idx[j];
               idx[j] = t;
            }
         }
      for (int i = 0; i < n; i++)
         Array::Push<ITArray<int> *, int>(result, idx[i]);
      return result;
   }

   static ITArray<int> *SortIndices(ISimpleTypeArray<double> *arr, string order)
   {
      if (arr == NULL)
      {
         return new IntArray(0, 0);
      }
      const int n = Array::Size<int, ISimpleTypeArray<double> *>(arr, INT_MIN);
      ITArray<int> *result = new IntArray(0, 0);
      int idx[];
      ArrayResize(idx, n);
      for (int i = 0; i < n; i++)
         idx[i] = i;
      const bool asc = (order != "descending");
      for (int i = 0; i < n; i++)
         for (int j = i + 1; j < n; j++)
         {
            const double vi = Array::Get<double, ISimpleTypeArray<double> *, int>(arr, idx[i], EMPTY_VALUE);
            const double vj = Array::Get<double, ISimpleTypeArray<double> *, int>(arr, idx[j], EMPTY_VALUE);
            const bool swap = asc ? (vi > vj) : (vi < vj);
            if (swap)
            {
               const int t = idx[i];
               idx[i] = idx[j];
               idx[j] = t;
            }
         }
      for (int i = 0; i < n; i++)
         Array::Push<ITArray<int> *, int>(result, idx[i]);
      return result;
   }
    
   static string Join(ITArray<string>* array, string concat)
   {
      string res = "";
      bool started = false;
      for (int i = 0; i < array.Size(); ++i)
      {
         string val = array.Get(i);
         if (val == NULL)
         {
            continue;
         }
         if (started)
         {
            res += concat;
         }
         started = true;
         res += val;
      }
      return res;
   }

   static double PercentileLinearInterpolationSorted(double &values[], int count, double percentage)
   {
      if (count <= 0)
      {
         return EMPTY_VALUE;
      }
      ArrayResize(values, count);
      ArraySort(values);
      if (count == 1 || percentage <= 0.0)
      {
         return values[0];
      }
      if (percentage >= 100.0)
      {
         return values[count - 1];
      }
      double rank = (percentage / 100.0) * (count - 1);
      int lower = (int)MathFloor(rank);
      int upper = (int)MathCeil(rank);
      if (lower < 0)
      {
         lower = 0;
      }
      if (upper > count - 1)
      {
         upper = count - 1;
      }
      if (lower == upper)
      {
         return values[lower];
      }
      double weight = rank - lower;
      return values[lower] + weight * (values[upper] - values[lower]);
   }
   static double PercentileLinearInterpolation(ISimpleTypeArray<double>* array, double percentage)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      int size = array.Size();
      double values[];
      ArrayResize(values, size);
      int count = 0;
      for (int i = 0; i < size; ++i)
      {
         double val = array.Get(i);
         if (val == EMPTY_VALUE)
         {
            continue;
         }
         values[count] = val;
         count++;
      }
      return PercentileLinearInterpolationSorted(values, count, percentage);
   }
   static double PercentileLinearInterpolation(ISimpleTypeArray<int>* array, double percentage)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      int size = array.Size();
      double values[];
      ArrayResize(values, size);
      int count = 0;
      for (int i = 0; i < size; ++i)
      {
         int val = array.Get(i);
         if (val == INT_MIN)
         {
            continue;
         }
         values[count] = val;
         count++;
      }
      return PercentileLinearInterpolationSorted(values, count, percentage);
   }

   static double MedianSorted(double &values[], int count)
   {
      if (count <= 0)
      {
         return EMPTY_VALUE;
      }
      ArrayResize(values, count);
      ArraySort(values);
      int mid = count / 2;
      if ((count % 2) == 1)
      {
         return values[mid];
      }
      return (values[mid - 1] + values[mid]) / 2.0;
   }
   static double Median(ISimpleTypeArray<double>* array)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      int size = array.Size();
      double values[];
      ArrayResize(values, size);
      int count = 0;
      for (int i = 0; i < size; ++i)
      {
         double val = array.Get(i);
         if (val == EMPTY_VALUE)
         {
            continue;
         }
         values[count] = val;
         count++;
      }
      return MedianSorted(values, count);
   }
   static double Median(ISimpleTypeArray<int>* array)
   {
      if (array == NULL || array.Size() == 0)
      {
         return EMPTY_VALUE;
      }
      int size = array.Size();
      double values[];
      ArrayResize(values, size);
      int count = 0;
      for (int i = 0; i < size; ++i)
      {
         int val = array.Get(i);
         if (val == INT_MIN)
         {
            continue;
         }
         values[count] = val;
         count++;
      }
      return MedianSorted(values, count);
   }
};

