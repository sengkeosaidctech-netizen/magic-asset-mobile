import '../models/company.dart';

/// Static company list (the company-scope selector).
const List<Company> kMockCompanies = [
  Company.all,
  Company(key: 'aidcTech', label: 'AIDC Tech'),
  Company(key: 'aidcTrading', label: 'AIDC Trading'),
  Company(key: 'aidcLogistic', label: 'AIDC Logistic'),
  Company(key: 'aidcGreen', label: 'AIDC Greenfarm'),
  Company(key: 'cosiNamphu', label: 'COSI Namphu'),
];
