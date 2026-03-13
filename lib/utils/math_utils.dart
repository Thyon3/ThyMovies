import 'dart:math' as math;

/// Mathematical utilities
/// 
/// This file provides various mathematical functions and utilities
/// including statistics, geometry, trigonometry, and advanced calculations

class MathUtils {
  // Private constructor to prevent instantiation
  MathUtils._();

  /// Calculate factorial
  static int factorial(int n) {
    if (n < 0) throw ArgumentError('Factorial is not defined for negative numbers');
    if (n <= 1) return 1;
    return n * factorial(n - 1);
  }

  /// Calculate factorial iteratively
  static int factorialIterative(int n) {
    if (n < 0) throw ArgumentError('Factorial is not defined for negative numbers');
    
    int result = 1;
    for (int i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  /// Calculate binomial coefficient
  static int binomialCoefficient(int n, int k) {
    if (k < 0 || k > n) return 0;
    if (k == 0 || k == n) return 1;
    
    k = math.min(k, n - k); // Take advantage of symmetry
    
    int result = 1;
    for (int i = 0; i < k; i++) {
      result = result * (n - i) ~/ (i + 1);
    }
    
    return result;
  }

  /// Calculate greatest common divisor (GCD)
  static int gcd(int a, int b) {
    while (b != 0) {
      final temp = b;
      b = a % b;
      a = temp;
    }
    return a.abs();
  }

  /// Calculate least common multiple (LCM)
  static int lcm(int a, int b) {
    if (a == 0 || b == 0) return 0;
    return (a.abs() ~/ gcd(a, b)) * b.abs();
  }

  /// Check if number is prime
  static bool isPrime(int n) {
    if (n <= 1) return false;
    if (n <= 3) return true;
    if (n % 2 == 0 || n % 3 == 0) return false;
    
    for (int i = 5; i * i <= n; i += 6) {
      if (n % i == 0 || n % (i + 2) == 0) return false;
    }
    
    return true;
  }

  /// Generate prime numbers up to n (Sieve of Eratosthenes)
  static List<int> generatePrimes(int n) {
    if (n < 2) return [];
    
    final sieve = List<bool>.filled(n + 1, true);
    sieve[0] = sieve[1] = false;
    
    for (int p = 2; p * p <= n; p++) {
      if (sieve[p]) {
        for (int i = p * p; i <= n; i += p) {
          sieve[i] = false;
        }
      }
    }
    
    final primes = <int>[];
    for (int i = 2; i <= n; i++) {
      if (sieve[i]) primes.add(i);
    }
    
    return primes;
  }

  /// Calculate Fibonacci number
  static int fibonacci(int n) {
    if (n < 0) throw ArgumentError('Fibonacci is not defined for negative numbers');
    if (n <= 1) return n;
    
    int a = 0, b = 1;
    for (int i = 2; i <= n; i++) {
      final temp = a + b;
      a = b;
      b = temp;
    }
    
    return b;
  }

  /// Calculate Fibonacci number using matrix exponentiation
  static int fibonacciMatrix(int n) {
    if (n < 0) throw ArgumentError('Fibonacci is not defined for negative numbers');
    if (n <= 1) return n;
    
    final matrix = [[1, 1], [1, 0]];
    final result = matrixPower(matrix, n - 1);
    
    return result[0][0];
  }

  /// Matrix exponentiation
  static List<List<int>> matrixPower(List<List<int>> matrix, int power) {
    if (power == 0) {
      return [[1, 0], [0, 1]]; // Identity matrix
    }
    
    if (power == 1) {
      return matrix;
    }
    
    if (power % 2 == 0) {
      final half = matrixPower(matrix, power ~/ 2);
      return matrixMultiply(half, half);
    } else {
      return matrixMultiply(matrix, matrixPower(matrix, power - 1));
    }
  }

  /// Matrix multiplication
  static List<List<int>> matrixMultiply(List<List<int>> a, List<List<int>> b) {
    final result = List<List<int>>.filled(
      a.length,
      List<int>.filled(b[0].length, 0),
    );
    
    for (int i = 0; i < a.length; i++) {
      for (int j = 0; j < b[0].length; j++) {
        for (int k = 0; k < b.length; k++) {
          result[i][j] += a[i][k] * b[k][j];
        }
      }
    }
    
    return result;
  }

  /// Calculate nth root
  static double nthRoot(double x, int n) {
    if (n <= 0) throw ArgumentError('Root degree must be positive');
    if (x < 0 && n % 2 == 0) throw ArgumentError('Even root of negative number');
    
    return math.pow(x, 1.0 / n);
  }

  /// Calculate power with integer exponent
  static double power(double base, int exponent) {
    if (exponent < 0) {
      return 1.0 / power(base, -exponent);
    }
    
    double result = 1.0;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    
    return result;
  }

  /// Calculate logarithm with custom base
  static double log(double x, double base) {
    if (x <= 0) throw ArgumentError('Logarithm is not defined for non-positive numbers');
    if (base <= 0 || base == 1) throw ArgumentError('Base must be positive and not equal to 1');
    
    return math.log(x) / math.log(base);
  }

  /// Calculate natural logarithm
  static double ln(double x) {
    return math.log(x);
  }

  /// Calculate base-10 logarithm
  static double log10(double x) {
    return math.log(x) / math.ln10;
  }

  /// Calculate base-2 logarithm
  static double log2(double x) {
    return math.log(x) / math.ln2;
  }

  /// Calculate exponential function
  static double exp(double x) {
    return math.exp(x);
  }

  /// Calculate hyperbolic sine
  static double sinh(double x) {
    return (math.exp(x) - math.exp(-x)) / 2;
  }

  /// Calculate hyperbolic cosine
  static double cosh(double x) {
    return (math.exp(x) + math.exp(-x)) / 2;
  }

  /// Calculate hyperbolic tangent
  static double tanh(double x) {
    return sinh(x) / cosh(x);
  }

  /// Calculate inverse hyperbolic sine
  static double asinh(double x) {
    return math.log(x + math.sqrt(x * x + 1));
  }

  /// Calculate inverse hyperbolic cosine
  static double acosh(double x) {
    if (x < 1) throw ArgumentError('acosh is not defined for x < 1');
    return math.log(x + math.sqrt(x * x - 1));
  }

  /// Calculate inverse hyperbolic tangent
  static double atanh(double x) {
    if (x.abs() >= 1) throw ArgumentError('atanh is not defined for |x| >= 1');
    return 0.5 * math.log((1 + x) / (1 - x));
  }

  /// Convert degrees to radians
  static double degreesToRadians(double degrees) {
    return degrees * (math.pi / 180);
  }

  /// Convert radians to degrees
  static double radiansToDegrees(double radians) {
    return radians * (180 / math.pi);
  }

  /// Normalize angle to [0, 2π)
  static double normalizeAngle(double angle) {
    angle = angle % (2 * math.pi);
    if (angle < 0) angle += 2 * math.pi;
    return angle;
  }

  /// Normalize angle to [0, 360)
  static double normalizeAngleDegrees(double angle) {
    angle = angle % 360;
    if (angle < 0) angle += 360;
    return angle;
  }

  /// Calculate distance between two points
  static double distance(double x1, double y1, double x2, double y2) {
    return math.sqrt(math.pow(x2 - x1, 2) + math.pow(y2 - y1, 2));
  }

  /// Calculate 3D distance between two points
  static double distance3D(double x1, double y1, double z1, double x2, double y2, double z2) {
    return math.sqrt(
      math.pow(x2 - x1, 2) + 
      math.pow(y2 - y1, 2) + 
      math.pow(z2 - z1, 2),
    );
  }

  /// Calculate Manhattan distance
  static double manhattanDistance(double x1, double y1, double x2, double y2) {
    return (x2 - x1).abs() + (y2 - y1).abs();
  }

  /// Calculate Chebyshev distance
  static double chebyshevDistance(double x1, double y1, double x2, double y2) {
    return math.max((x2 - x1).abs(), (y2 - y1).abs());
  }

  /// Calculate Minkowski distance
  static double minkowskiDistance(double x1, double y1, double x2, double y2, double p) {
    return math.pow(
      math.pow((x2 - x1).abs(), p) + math.pow((y2 - y1).abs(), p),
      1 / p,
    );
  }

  /// Calculate Euclidean distance
  static double euclideanDistance(double x1, double y1, double x2, double y2) {
    return distance(x1, y1, x2, y2);
  }

  /// Calculate dot product
  static double dotProduct(List<double> a, List<double> b) {
    if (a.length != b.length) throw ArgumentError('Vectors must have same length');
    
    double result = 0;
    for (int i = 0; i < a.length; i++) {
      result += a[i] * b[i];
    }
    return result;
  }

  /// Calculate cross product (3D)
  static List<double> crossProduct(List<double> a, List<double> b) {
    if (a.length != 3 || b.length != 3) throw ArgumentError('Vectors must be 3D');
    
    return [
      a[1] * b[2] - a[2] * b[1],
      a[2] * b[0] - a[0] * b[2],
      a[0] * b[1] - a[1] * b[0],
    ];
  }

  /// Calculate vector magnitude
  static double vectorMagnitude(List<double> vector) {
    double sum = 0;
    for (final component in vector) {
      sum += component * component;
    }
    return math.sqrt(sum);
  }

  /// Normalize vector
  static List<double> normalizeVector(List<double> vector) {
    final magnitude = vectorMagnitude(vector);
    if (magnitude == 0) throw ArgumentError('Cannot normalize zero vector');
    
    return vector.map((component) => component / magnitude).toList();
  }

  /// Calculate angle between vectors
  static double angleBetweenVectors(List<double> a, List<double> b) {
    final dot = dotProduct(a, b);
    final magnitudeA = vectorMagnitude(a);
    final magnitudeB = vectorMagnitude(b);
    
    return math.acos(dot / (magnitudeA * magnitudeB));
  }

  /// Linear interpolation
  static double lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }

  /// Bilinear interpolation
  static double bilinearInterpolation(
    double x00, double x01, double x10, double x11,
    double tx, double ty,
  ) {
    final a = lerp(x00, x01, tx);
    final b = lerp(x10, x11, tx);
    return lerp(a, b, ty);
  }

  /// Trilinear interpolation
  static double trilinearInterpolation(
    double x000, double x001, double x010, double x011,
    double x100, double x101, double x110, double x111,
    double tx, double ty, double tz,
  ) {
    final a = bilinearInterpolation(x000, x001, x010, x011, tx, ty);
    final b = bilinearInterpolation(x100, x101, x110, x111, tx, ty);
    return lerp(a, b, tz);
  }

  /// Bezier curve point
  static double bezierCurve(List<double> controlPoints, double t) {
    if (controlPoints.isEmpty) return 0;
    if (controlPoints.length == 1) return controlPoints[0];
    
    final newControlPoints = <double>[];
    for (int i = 0; i < controlPoints.length - 1; i++) {
      newControlPoints.add(lerp(controlPoints[i], controlPoints[i + 1], t));
    }
    
    return bezierCurve(newControlPoints, t);
  }

  /// Catmull-Rom spline point
  static double catmullRomSpline(
    double p0, double p1, double p2, double p3,
    double t,
  ) {
    final t2 = t * t;
    final t3 = t2 * t;
    
    return 0.5 * (
      (2 * p1) +
      (-p0 + p2) * t +
      (2 * p0 - 5 * p1 + 4 * p2 - p3) * t2 +
      (-p0 + 3 * p1 - 3 * p2 + p3) * t3
    );
  }

  /// Calculate mean
  static double mean(List<double> values) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate mean of empty list');
    return values.reduce((a, b) => a + b) / values.length;
  }

  /// Calculate median
  static double median(List<double> values) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate median of empty list');
    
    final sorted = List<double>.from(values)..sort();
    final length = sorted.length;
    
    if (length.isOdd) {
      return sorted[length ~/ 2];
    } else {
      return (sorted[length ~/ 2 - 1] + sorted[length ~/ 2]) / 2;
    }
  }

  /// Calculate mode
  static List<double> mode(List<double> values) {
    if (values.isEmpty) return [];
    
    final frequency = <double, int>{};
    for (final value in values) {
      frequency[value] = (frequency[value] ?? 0) + 1;
    }
    
    final maxFrequency = frequency.values.reduce(math.max);
    return frequency.entries
        .where((entry) => entry.value == maxFrequency)
        .map((entry) => entry.key)
        .toList();
  }

  /// Calculate variance
  static double variance(List<double> values) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate variance of empty list');
    
    final avg = mean(values);
    final sum = values.map((value) => math.pow(value - avg, 2)).reduce((a, b) => a + b);
    return sum / values.length;
  }

  /// Calculate standard deviation
  static double standardDeviation(List<double> values) {
    return math.sqrt(variance(values));
  }

  /// Calculate sample variance
  static double sampleVariance(List<double> values) {
    if (values.length < 2) throw ArgumentError('Need at least 2 values for sample variance');
    
    final avg = mean(values);
    final sum = values.map((value) => math.pow(value - avg, 2)).reduce((a, b) => a + b);
    return sum / (values.length - 1);
  }

  /// Calculate sample standard deviation
  static double sampleStandardDeviation(List<double> values) {
    return math.sqrt(sampleVariance(values));
  }

  /// Calculate percentile
  static double percentile(List<double> values, double p) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate percentile of empty list');
    if (p < 0 || p > 100) throw ArgumentError('Percentile must be between 0 and 100');
    
    final sorted = List<double>.from(values)..sort();
    final index = (p / 100) * (sorted.length - 1);
    
    if (index.isInteger) {
      return sorted[index.toInt()];
    } else {
      final lower = index.floor();
      final upper = index.ceil();
      final weight = index - lower;
      return sorted[lower] * (1 - weight) + sorted[upper] * weight;
    }
  }

  /// Calculate quartiles
  static Map<String, double> quartiles(List<double> values) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate quartiles of empty list');
    
    return {
      'q1': percentile(values, 25),
      'q2': percentile(values, 50), // median
      'q3': percentile(values, 75),
    };
  }

  /// Calculate interquartile range (IQR)
  static double interquartileRange(List<double> values) {
    final qts = quartiles(values);
    return qts['q3']! - qts['q1']!;
  }

  /// Calculate skewness
  static double skewness(List<double> values) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate skewness of empty list');
    
    final avg = mean(values);
    final std = standardDeviation(values);
    final n = values.length;
    
    final sum = values.map((value) => math.pow((value - avg) / std, 3)).reduce((a, b) => a + b);
    return sum / n;
  }

  /// Calculate kurtosis
  static double kurtosis(List<double> values) {
    if (values.isEmpty) throw ArgumentError('Cannot calculate kurtosis of empty list');
    
    final avg = mean(values);
    final std = standardDeviation(values);
    final n = values.length;
    
    final sum = values.map((value) => math.pow((value - avg) / std, 4)).reduce((a, b) => a + b);
    return sum / n - 3; // Excess kurtosis
  }

  /// Calculate correlation coefficient
  static double correlation(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) throw ArgumentError('Lists must have same non-zero length');
    
    final n = x.length;
    final sumX = x.reduce((a, b) => a + b);
    final sumY = y.reduce((a, b) => a + b);
    final sumXY = x.asMap().entries.map((entry) => entry.value * y[entry.key]).reduce((a, b) => a + b);
    final sumX2 = x.map((value) => value * value).reduce((a, b) => a + b);
    final sumY2 = y.map((value) => value * value).reduce((a, b) => a + b);
    
    final numerator = n * sumXY - sumX * sumY;
    final denominator = math.sqrt((n * sumX2 - sumX * sumX) * (n * sumY2 - sumY * sumY));
    
    return denominator == 0 ? 0 : numerator / denominator;
  }

  /// Calculate covariance
  static double covariance(List<double> x, List<double> y) {
    if (x.length != y.length || x.isEmpty) throw ArgumentError('Lists must have same non-zero length');
    
    final n = x.length;
    final meanX = mean(x);
    final meanY = mean(y);
    
    final sum = x.asMap().entries.map((entry) => (entry.value - meanX) * (y[entry.key] - meanY)).reduce((a, b) => a + b);
    return sum / n;
  }

  /// Linear regression
  static LinearRegressionResult linearRegression(List<double> x, List<double> y) {
    if (x.length != y.length || x.length < 2) throw ArgumentError('Need at least 2 points for regression');
    
    final n = x.length;
    final sumX = x.reduce((a, b) => a + b);
    final sumY = y.reduce((a, b) => a + b);
    final sumXY = x.asMap().entries.map((entry) => entry.value * y[entry.key]).reduce((a, b) => a + b);
    final sumX2 = x.map((value) => value * value).reduce((a, b) => a + b);
    
    final slope = (n * sumXY - sumX * sumY) / (n * sumX2 - sumX * sumX);
    final intercept = (sumY - slope * sumX) / n;
    final r = correlation(x, y);
    
    return LinearRegressionResult(slope, intercept, r);
  }

  /// Polynomial regression (quadratic)
  static PolynomialRegressionResult polynomialRegression(List<double> x, List<double> y) {
    if (x.length != y.length || x.length < 3) throw ArgumentError('Need at least 3 points for quadratic regression');
    
    final n = x.length;
    double sumX = 0, sumX2 = 0, sumX3 = 0, sumX4 = 0;
    double sumY = 0, sumXY = 0, sumX2Y = 0;
    
    for (int i = 0; i < n; i++) {
      final xi = x[i];
      final yi = y[i];
      final xi2 = xi * xi;
      final xi3 = xi2 * xi;
      final xi4 = xi3 * xi;
      
      sumX += xi;
      sumX2 += xi2;
      sumX3 += xi3;
      sumX4 += xi4;
      sumY += yi;
      sumXY += xi * yi;
      sumX2Y += xi2 * yi;
    }
    
    // Solve system of equations for a, b, c in y = ax^2 + bx + c
    final matrix = [
      [sumX4, sumX3, sumX2],
      [sumX3, sumX2, sumX],
      [sumX2, sumX, n],
    ];
    
    final vector = [sumX2Y, sumXY, sumY];
    
    final solution = solveLinearSystem(matrix, vector);
    
    return PolynomialRegressionResult(solution[0], solution[1], solution[2]);
  }

  /// Solve linear system using Gaussian elimination
  static List<double> solveLinearSystem(List<List<double>> matrix, List<double> vector) {
    final n = matrix.length;
    
    // Augmented matrix
    final augmented = List<List<double>>.generate(
      n,
      (i) => [...matrix[i], vector[i]],
    );
    
    // Gaussian elimination
    for (int i = 0; i < n; i++) {
      // Find pivot
      int maxRow = i;
      for (int k = i + 1; k < n; k++) {
        if (augmented[k][i].abs() > augmented[maxRow][i].abs()) {
          maxRow = k;
        }
      }
      
      // Swap rows
      if (maxRow != i) {
        final temp = augmented[i];
        augmented[i] = augmented[maxRow];
        augmented[maxRow] = temp;
      }
      
      // Make all rows below this one 0 in current column
      for (int k = i + 1; k < n; k++) {
        final factor = augmented[k][i] / augmented[i][i];
        for (int j = i; j <= n; j++) {
          augmented[k][j] -= factor * augmented[i][j];
        }
      }
    }
    
    // Back substitution
    final solution = List<double>.filled(n, 0);
    for (int i = n - 1; i >= 0; i--) {
      solution[i] = augmented[i][n];
      for (int j = i + 1; j < n; j++) {
        solution[i] -= augmented[i][j] * solution[j];
      }
      solution[i] /= augmented[i][i];
    }
    
    return solution;
  }

  /// Calculate factorial using gamma function approximation
  static double factorialGamma(double n) {
    if (n < 0) throw ArgumentError('Factorial is not defined for negative numbers');
    if (n.isInteger) return factorial(n.toInt()).toDouble();
    
    // Stirling's approximation
    return math.sqrt(2 * math.pi * n) * math.pow(n / math.e, n);
  }

  /// Calculate binomial probability
  static double binomialProbability(int n, int k, double p) {
    if (k < 0 || k > n) return 0;
    if (p < 0 || p > 1) throw ArgumentError('Probability must be between 0 and 1');
    
    return binomialCoefficient(n, k) * math.pow(p, k) * math.pow(1 - p, n - k);
  }

  /// Calculate Poisson probability
  static double poissonProbability(int k, double lambda) {
    if (k < 0) return 0;
    if (lambda <= 0) throw ArgumentError('Lambda must be positive');
    
    return math.pow(lambda, k) * math.exp(-lambda) / factorial(k);
  }

  /// Calculate normal distribution probability density
  static double normalPDF(double x, double mean, double stdDev) {
    if (stdDev <= 0) throw ArgumentError('Standard deviation must be positive');
    
    final exponent = -math.pow(x - mean, 2) / (2 * stdDev * stdDev);
    return (1 / (stdDev * math.sqrt(2 * math.pi))) * math.exp(exponent);
  }

  /// Calculate normal distribution cumulative probability
  static double normalCDF(double x, double mean, double stdDev) {
    if (stdDev <= 0) throw ArgumentError('Standard deviation must be positive');
    
    final z = (x - mean) / stdDev;
    return 0.5 * (1 + erf(z / math.sqrt(2)));
  }

  /// Error function approximation
  static double erf(double x) {
    // Abramowitz and Stegun formula 7.1.26
    final a1 = 0.254829592;
    final a2 = -0.284496736;
    final a3 = 1.421413741;
    final a4 = -1.453152027;
    final a5 = 1.061405429;
    final p = 0.3275911;
    
    final sign = x < 0 ? -1 : 1;
    x = x.abs();
    
    final t = 1.0 / (1.0 + p * x);
    final y = 1.0 - (((((a5 * t + a4) * t) + a3) * t + a2) * t + a1) * t * math.exp(-x * x);
    
    return sign * y;
  }

  /// Calculate inverse error function
  static double erfc(double x) {
    return 1 - erf(x);
  }

  /// Calculate inverse normal CDF
  static double inverseNormalCDF(double p, double mean, double stdDev) {
    if (p <= 0 || p >= 1) throw ArgumentError('Probability must be between 0 and 1');
    if (stdDev <= 0) throw ArgumentError('Standard deviation must be positive');
    
    // Beasley-Springer-Moro approximation
    final a = [0, -3.969683028665376e+01, 2.209460984245205e+02,
               -2.759285104469687e+02, 1.383577518672690e+02,
               -3.066479806614716e+01, 2.506628277459239e+00];
    
    final b = [0, -5.447609879822406e+01, 1.615858368580409e+02,
               -1.556989798598866e+02, 6.680131188771972e+01,
               -1.328068155288572e+01];
    
    final c = [0, -7.784894002430293e-03, -3.223964580411365e-01,
               -2.400758277161838e+00, -2.549732539343734e+00,
               4.374664141464968e+00, 2.938163982698783e+00];
    
    final d = [0, 7.784695709041462e-03, 3.224671290700398e-01,
               2.445134137142996e+00, 3.754408661907416e+00];
    
    final pLow = 0.02425;
    final pHigh = 1 - pLow;
    
    double q, r;
    
    if (p < pLow) {
      // Rational approximation for lower region
      q = math.sqrt(-2 * math.log(p));
      r = (((((c[1] * q + c[2]) * q + c[3]) * q + c[4]) * q + c[5]) * q + c[6]) /
          ((((d[1] * q + d[2]) * q + d[3]) * q + d[4]) * q + 1);
    } else if (p <= pHigh) {
      // Rational approximation for central region
      q = p - 0.5;
      r = q * q;
      r = (((((a[1] * r + a[2]) * r + a[3]) * r + a[4]) * r + a[5]) * r + a[6]) * q /
          (((((b[1] * r + b[2]) * r + b[3]) * r + b[4]) * r + b[5]) * r + 1);
    } else {
      // Rational approximation for upper region
      q = math.sqrt(-2 * math.log(1 - p));
      r = (((((c[1] * q + c[2]) * q + c[3]) * q + c[4]) * q + c[5]) * q + c[6]) /
          ((((d[1] * q + d[2]) * q + d[3]) * q + d[4]) * q + 1);
      r = -r;
    }
    
    return mean + stdDev * r;
  }

  /// Calculate chi-square statistic
  static double chiSquare(List<double> observed, List<double> expected) {
    if (observed.length != expected.length) throw ArgumentError('Lists must have same length');
    
    double chi2 = 0;
    for (int i = 0; i < observed.length; i++) {
      if (expected[i] == 0) throw ArgumentError('Expected values cannot be zero');
      chi2 += math.pow(observed[i] - expected[i], 2) / expected[i];
    }
    
    return chi2;
  }

  /// Calculate t-statistic
  static double tStatistic(double mean, double stdDev, int n, double hypothesizedMean) {
    if (n <= 1) throw ArgumentError('Sample size must be greater than 1');
    if (stdDev <= 0) throw ArgumentError('Standard deviation must be positive');
    
    return (mean - hypothesizedMean) / (stdDev / math.sqrt(n));
  }

  /// Calculate F-statistic
  static double fStatistic(double variance1, double variance2, int df1, int df2) {
    if (df1 <= 0 || df2 <= 0) throw ArgumentError('Degrees of freedom must be positive');
    if (variance1 <= 0 || variance2 <= 0) throw ArgumentError('Variances must be positive');
    
    return variance1 / variance2;
  }

  /// Calculate p-value for t-test
  static double tTestPValue(double tStatistic, int degreesOfFreedom) {
    if (degreesOfFreedom <= 0) throw ArgumentError('Degrees of freedom must be positive');
    
    // Simplified p-value calculation
    final absT = tStatistic.abs();
    if (absT < 0.1) return 1.0;
    
    // Use approximation for large degrees of freedom
    if (degreesOfFreedom > 30) {
      return 2 * (1 - normalCDF(absT, 0, 1));
    }
    
    // For smaller degrees of freedom, use approximation
    return 2 * (1 - betaIncomplete(degreesOfFreedom / 2, 0.5, degreesOfFreedom / (degreesOfFreedom + absT * absT)));
  }

  /// Beta incomplete function approximation
  static double betaIncomplete(double a, double b, double x) {
    // Simplified approximation
    if (x == 0) return 0;
    if (x == 1) return 1;
    
    // Use series expansion approximation
    double sum = 0;
    for (int n = 0; n < 100; n++) {
      final term = math.pow(x, n) * math.gamma(a + n) / (math.gamma(a) * math.factorial(n));
      sum += term;
      if (term.abs() < 1e-10) break;
    }
    
    return sum * math.pow(x, a) * math.pow(1 - x, b) / math.gamma(a + b);
  }

  /// Round to nearest multiple
  static double roundToMultiple(double value, double multiple) {
    return (value / multiple).round() * multiple;
  }

  /// Round to specified decimal places
  static double roundToDecimalPlaces(double value, int decimalPlaces) {
    final factor = math.pow(10, decimalPlaces);
    return (value * factor).round() / factor;
  }

  /// Clamp value between min and max
  static double clamp(double value, double min, double max) {
    return value.clamp(min, max);
  }

  /// Interpolate between two values
  static double interpolate(double start, double end, double t) {
    return start + (end - start) * t.clamp(0.0, 1.0);
  }

  /// Ease in-out interpolation
  static double easeInOut(double t) {
    return t < 0.5 ? 2 * t * t : -1 + (4 - 2 * t) * t;
  }

  /// Ease in interpolation
  static double easeIn(double t) {
    return t * t;
  }

  /// Ease out interpolation
  static double easeOut(double t) {
    return 1 - (1 - t) * (1 - t);
  }

  /// Bounce interpolation
  static double bounce(double t) {
    if (t < 1 / 2.75) {
      return 7.5625 * t * t;
    } else if (t < 2 / 2.75) {
      return 7.5625 * (t -= 1.5 / 2.75) * t + 0.75;
    } else if (t < 2.5 / 2.75) {
      return 7.5625 * (t -= 2.25 / 2.75) * t + 0.9375;
    } else {
      return 7.5625 * (t -= 2.625 / 2.75) * t + 0.984375;
    }
  }

  /// Elastic interpolation
  static double elastic(double t) {
    return -math.pow(2, 10 * (t - 1)) * math.sin((t - 1.1) * 5 * math.pi);
  }

  /// Back interpolation
  static double back(double t) {
    return t * t * (2.70158 * t - 1.70158);
  }

  /// Calculate area of circle
  static double circleArea(double radius) {
    return math.pi * radius * radius;
  }

  /// Calculate circumference of circle
  static double circleCircumference(double radius) {
    return 2 * math.pi * radius;
  }

  /// Calculate area of triangle
  static double triangleArea(double base, double height) {
    return 0.5 * base * height;
  }

  /// Calculate area of triangle using Heron's formula
  static double triangleAreaFromSides(double a, double b, double c) {
    final s = (a + b + c) / 2;
    return math.sqrt(s * (s - a) * (s - b) * (s - c));
  }

  /// Calculate area of rectangle
  static double rectangleArea(double width, double height) {
    return width * height;
  }

  /// Calculate perimeter of rectangle
  static double rectanglePerimeter(double width, double height) {
    return 2 * (width + height);
  }

  /// Calculate area of trapezoid
  static double trapezoidArea(double base1, double base2, double height) {
    return 0.5 * (base1 + base2) * height;
  }

  /// Calculate area of ellipse
  static double ellipseArea(double semiMajor, double semiMinor) {
    return math.pi * semiMajor * semiMinor;
  }

  /// Calculate perimeter of ellipse (approximation)
  static double ellipsePerimeter(double semiMajor, double semiMinor) {
    final h = math.pow((semiMajor - semiMinor), 2) / math.pow((semiMajor + semiMinor), 2);
    return math.pi * (semiMajor + semiMinor) * (1 + (3 * h) / (10 + math.sqrt(4 - 3 * h)));
  }

  /// Calculate volume of sphere
  static double sphereVolume(double radius) {
    return (4.0 / 3.0) * math.pi * math.pow(radius, 3);
  }

  /// Calculate surface area of sphere
  static double sphereSurfaceArea(double radius) {
    return 4 * math.pi * radius * radius;
  }

  /// Calculate volume of cylinder
  static double cylinderVolume(double radius, double height) {
    return math.pi * radius * radius * height;
  }

  /// Calculate surface area of cylinder
  static double cylinderSurfaceArea(double radius, double height) {
    return 2 * math.pi * radius * (radius + height);
  }

  /// Calculate volume of cone
  static double coneVolume(double radius, double height) {
    return (1.0 / 3.0) * math.pi * radius * radius * height;
  }

  /// Calculate surface area of cone
  static double coneSurfaceArea(double radius, double height) {
    final slantHeight = math.sqrt(radius * radius + height * height);
    return math.pi * radius * (radius + slantHeight);
  }

  /// Calculate volume of pyramid
  static double pyramidVolume(double baseArea, double height) {
    return (1.0 / 3.0) * baseArea * height;
  }

  /// Calculate volume of cube
  static double cubeVolume(double side) {
    return side * side * side;
  }

  /// Calculate surface area of cube
  static double cubeSurfaceArea(double side) {
    return 6 * side * side;
  }

  /// Calculate volume of rectangular prism
  static double rectangularPrismVolume(double length, double width, double height) {
    return length * width * height;
  }

  /// Calculate surface area of rectangular prism
  static double rectangularPrismSurfaceArea(double length, double width, double height) {
    return 2 * (length * width + width * height + height * length);
  }
}

/// Linear regression result
class LinearRegressionResult {
  final double slope;
  final double intercept;
  final double correlation;

  LinearRegressionResult(this.slope, this.intercept, this.correlation);

  /// Predict y value for given x
  double predict(double x) {
    return slope * x + intercept;
  }

  /// Calculate R-squared
  double get rSquared => correlation * correlation;

  @override
  String toString() {
    return 'LinearRegressionResult(slope: $slope, intercept: $intercept, correlation: $correlation, rSquared: $rSquared)';
  }
}

/// Polynomial regression result
class PolynomialRegressionResult {
  final double a; // coefficient for x^2
  final double b; // coefficient for x
  final double c; // constant term

  PolynomialRegressionResult(this.a, this.b, this.c);

  /// Predict y value for given x
  double predict(double x) {
    return a * x * x + b * x + c;
  }

  /// Find vertex of parabola
  double get vertexX => -b / (2 * a);
  double get vertexY => predict(vertexX);

  /// Check if parabola opens upward
  bool get opensUpward => a > 0;

  @override
  String toString() {
    return 'PolynomialRegressionResult(a: $a, b: $b, c: $c)';
  }
}

/// Statistical utilities
class StatisticsUtils {
  /// Calculate z-score
  static double zScore(double value, double mean, double stdDev) {
    if (stdDev == 0) throw ArgumentError('Standard deviation cannot be zero');
    return (value - mean) / stdDev;
  }

  /// Calculate confidence interval
  static ConfidenceInterval confidenceInterval(
    List<double> sample,
    double confidenceLevel,
  ) {
    if (sample.isEmpty) throw ArgumentError('Sample cannot be empty');
    if (confidenceLevel <= 0 || confidenceLevel >= 1) throw ArgumentError('Confidence level must be between 0 and 1');
    
    final mean = MathUtils.mean(sample);
    final stdError = MathUtils.sampleStandardDeviation(sample) / math.sqrt(sample.length);
    
    // For large samples, use normal distribution
    final zScore = MathUtils.inverseNormalCDF(1 - (1 - confidenceLevel) / 2, 0, 1);
    final margin = zScore * stdError;
    
    return ConfidenceInterval(
      lower: mean - margin,
      upper: mean + margin,
      mean: mean,
      confidenceLevel: confidenceLevel,
    );
  }

  /// Perform hypothesis test (two-tailed)
  static HypothesisTestResult hypothesisTest(
    List<double> sample,
    double hypothesizedMean,
    double significanceLevel,
  ) {
    if (sample.isEmpty) throw ArgumentError('Sample cannot be empty');
    if (significanceLevel <= 0 || significanceLevel >= 1) throw ArgumentError('Significance level must be between 0 and 1');
    
    final mean = MathUtils.mean(sample);
    final stdDev = MathUtils.sampleStandardDeviation(sample);
    final n = sample.length;
    
    final tStat = MathUtils.tStatistic(mean, stdDev, n, hypothesizedMean);
    final pValue = MathUtils.tTestPValue(tStat, n - 1);
    
    final rejectNull = pValue < significanceLevel;
    
    return HypothesisTestResult(
      tStatistic: tStat,
      pValue: pValue,
      rejectNull: rejectNull,
      significanceLevel: significanceLevel,
      hypothesizedMean: hypothesizedMean,
      sampleMean: mean,
    );
  }

  /// Calculate effect size (Cohen's d)
  static double cohensD(List<double> group1, List<double> group2) {
    if (group1.isEmpty || group2.isEmpty) throw ArgumentError('Groups cannot be empty');
    
    final mean1 = MathUtils.mean(group1);
    final mean2 = MathUtils.mean(group2);
    final stdDev1 = MathUtils.sampleStandardDeviation(group1);
    final stdDev2 = MathUtils.sampleStandardDeviation(group2);
    
    final pooledStdDev = math.sqrt(((group1.length - 1) * stdDev1 * stdDev1 + (group2.length - 1) * stdDev2 * stdDev2) / (group1.length + group2.length - 2));
    
    return (mean1 - mean2) / pooledStdDev;
  }

  /// Interpret effect size
  static String interpretEffectSize(double effectSize) {
    final absEffect = effectSize.abs();
    if (absEffect < 0.2) return 'negligible';
    if (absEffect < 0.5) return 'small';
    if (absEffect < 0.8) return 'medium';
    return 'large';
  }
}

/// Confidence interval result
class ConfidenceInterval {
  final double lower;
  final double upper;
  final double mean;
  final double confidenceLevel;

  ConfidenceInterval({
    required this.lower,
    required this.upper,
    required this.mean,
    required this.confidenceLevel,
  });

  double get width => upper - lower;

  @override
  String toString() {
    return 'ConfidenceInterval(mean: $mean, lower: $lower, upper: $upper, confidenceLevel: $confidenceLevel, width: $width)';
  }
}

/// Hypothesis test result
class HypothesisTestResult {
  final double tStatistic;
  final double pValue;
  final bool rejectNull;
  final double significanceLevel;
  final double hypothesizedMean;
  final double sampleMean;

  HypothesisTestResult({
    required this.tStatistic,
    required this.pValue,
    required this.rejectNull,
    required this.significanceLevel,
    required this.hypothesizedMean,
    required this.sampleMean,
  });

  @override
  String toString() {
    return 'HypothesisTestResult(tStatistic: $tStatistic, pValue: $pValue, rejectNull: $rejectNull, significanceLevel: $significanceLevel)';
  }
}
