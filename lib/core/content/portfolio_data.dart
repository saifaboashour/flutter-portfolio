import 'portfolio_models.dart';

/// Single source of truth for public portfolio content.
abstract final class PortfolioData {
  static const profile = PortfolioProfile(
    name: 'Seif Abuashour',
    title: 'Senior Flutter Engineer',
    subtitle: 'Mobile Architecture · iOS & Android · NestJS Backend',
    location: 'Amman, Jordan',
    email: 'saifaboashour98@gmail.com',
    githubUrl: 'https://github.com/saifaboashour',
    linkedInUrl: 'https://www.linkedin.com/in/seif-abuashour-4632aa163/',
    // Default download: Senior Flutter Engineer CV (text-based, ATS-readable).
    cvPublicPath: 'cv/Seif_Abuashour_CV.pdf',
    cvDownloadFileName: 'Seif_Abuashour_Senior_Flutter_Engineer.pdf',
    fullStackCvPublicPath: 'cv/Seif_Abuashour_Full_Stack_CV.pdf',
    aboutSummary:
        'Senior Flutter Engineer with 7 years of mobile development. I built '
        'the Truckin Central mobile app, a US trucking operations platform, '
        'from scratch and owned every release for four and a half years '
        '(25+ App Store versions), staying on it through the company\'s '
        'merger into DevNas.\n\n'
        'I led a 3 to 4 person team at Emperor Soft and have delivered about '
        '10 client and product apps across logistics, health, retail, fintech '
        'and ride-hailing. I also build the backend: I am currently delivering '
        'Mofeed end to end with Flutter and NestJS, and I work with Node.js, '
        'Express, Next.js, PostgreSQL, MySQL, MongoDB and Supabase.\n\n'
        'I value maintainable architecture, practical testing, clear '
        'communication, and shipping software end to end. Outside client '
        'work I run independent cyber threat intelligence research.',
    experiences: [
      ExperienceItem(
        organization: 'DevNas',
        role: 'Application Developer',
        period: 'Sep 2025 – Oct 2026',
        highlights: [
          'Truckin Central merged into DevNas in Sep 2025; stayed the owner of the Truckin Central mobile app, responsible for its architecture, API integration and every release.',
          'In parallel, delivered features and fixes for DevNas\'s education-sector Flutter app.',
          'Reviewed code and mentored developers.',
        ],
      ),
      ExperienceItem(
        organization: 'Truckin Central',
        role: 'Flutter Developer',
        period: 'Mar 2022 – Sep 2025',
        highlights: [
          'Built the Truckin Central mobile app for iOS and Android from scratch: driver and load management, driver recruitment and document workflows.',
          'Chose the architecture and state management, and built reusable components shared across the company\'s mobile apps.',
          'Shipped every App Store and Google Play release through Azure DevOps and Git; 25+ iOS versions to date.',
          'Built trip-cost estimation with the backend team, combining TollGuru routing and toll data with internal fuel-price data.',
        ],
      ),
      ExperienceItem(
        organization: 'Emperor Soft',
        role: 'Team Leader and Mobile Developer',
        period: 'Jul 2020 – Jul 2021',
        highlights: [
          'Led a team of 3 to 4 developers delivering mobile and web apps for clients; planned work, reviewed code and built mobile features.',
          'Led delivery of Bitaqaty, a prepaid-card platform for local traders with OCR and SMS-reader tools.',
        ],
      ),
      ExperienceItem(
        organization: 'Fz3a',
        role: 'Mobile Developer',
        period: '2019 – 2020',
        highlights: [
          'Built client apps in Flutter, Kotlin and Swift for transport, health, point-of-sale and retail clients.',
        ],
      ),
      ExperienceItem(
        organization: 'Freelance',
        role: 'Mobile and Backend Developer',
        period: '2018 – Present · project-based, alongside employment',
        highlights: [
          'Mofeed (current): research participation platform. Building the Flutter apps, NestJS backend, web frontend and deployment.',
          'VaxBuddy: child vaccination tracker. Built the Flutter app, Node.js backend and time-zone-aware reminder jobs; live on both stores.',
          'For Emperor Soft, on demand: Target Car Jo, a Flutter ride-hailing and pickup-truck service with client, driver and admin apps; Click & Fix, an Android, iOS and dashboard service app.',
          'Earlier client apps: Baqalaty (grocery platform, Kotlin), On The Road (service-provider marketplace, Kotlin), Daberni (Kotlin, Swift), Flycon (GPS tracker device and Android app).',
        ],
      ),
    ],
    projects: [
      ProjectItem(
        title: 'Mofeed',
        category: 'Mobile + Backend · Client project',
        description:
            'Research participation platform for discovering studies, answering questionnaires, and supporting researcher workflows.',
        contribution:
            'Sole developer of the Flutter apps, NestJS backend, web frontend and deployment. In client review.',
        technologies: ['Flutter', 'NestJS', 'Web frontend', 'REST APIs', 'Deployment'],
        status: 'In development',
      ),
      ProjectItem(
        title: 'TimmiBook',
        category: 'Full-Stack Web · Independent product',
        description:
            'Appointment scheduling and booking platform for service providers and customers.',
        contribution:
            'Owner and sole developer. Built with Next.js, React, TypeScript and Supabase, tested with Vitest and Playwright.',
        technologies: ['Next.js', 'React', 'TypeScript', 'Supabase', 'Vitest', 'Playwright'],
        imageAsset: 'assets/projects/timmibook.png',
      ),
      ProjectItem(
        title: 'VaxBuddy',
        category: 'Mobile + Backend · Freelance healthcare project',
        description:
            'Child vaccination tracker for Jordan, Saudi Arabia and Egypt. Live on the App Store and Google Play, 100+ installs, rated 5.0.',
        contribution:
            'Built the Flutter app, Node.js backend, web frontend and time-zone-aware reminder jobs; deployed on a Linux VPS.',
        technologies: ['Flutter', 'Node.js', 'Web frontend', 'REST APIs', 'Scheduled jobs'],
        status: 'Published',
        liveUrl: 'https://vaxbuddy.com/',
        appStoreUrl: 'https://apps.apple.com/jo/app/vaxbuddy/id6758889655',
        playStoreUrl: 'https://play.google.com/store/apps/details?id=com.elm4g0.vaxbuddy',
      ),
      ProjectItem(
        title: 'Mate',
        category: 'Backend + Mobile · Independent product',
        description:
            'Ride-sharing and carpooling product developed through multiple versions.',
        contribution:
            'Own product. Customized a Laravel and Firebase first version, then built Mate v2 with a Node.js, Express, MySQL and Socket.IO backend for real-time trips. Source remains private.',
        technologies: ['Laravel', 'Firebase', 'Node.js', 'Express', 'MySQL', 'Socket.IO'],
        imageAsset: 'assets/projects/mate.png',
      ),
      ProjectItem(
        title: 'Truckin Central',
        category: 'Mobile · Professional team project',
        description:
            'Production Flutter app for a US trucking operations platform: driver and load management, recruitment and document workflows.',
        contribution:
            'Built the app from scratch and owned its architecture and every release from 2022 to Oct 2026 (25+ iOS versions), including a contribution to TollGuru-based trip-cost estimation with the backend team.',
        technologies: ['Flutter', 'Dart', 'REST APIs', 'State management', 'Azure DevOps'],
        appStoreUrl: 'https://apps.apple.com/app/id6443468920',
      ),
      ProjectItem(
        title: 'Sprigg',
        category: 'Native iOS · Independent finance product',
        description:
            'iOS personal finance app for tracking expenses, budgets, savings goals, and subscriptions.',
        contribution:
            'Developed native SwiftUI and SwiftData personal-finance workflows and budget dashboards, with original mascot assets and local-first design.',
        technologies: ['Swift', 'SwiftUI', 'SwiftData', 'iOS', 'Personal finance'],
        imageAsset: 'assets/projects/sprigg.png',
        status: 'In development',
      ),
      ProjectItem(
        title: 'Wolf CEO',
        category: 'Native iOS · Independent product',
        description:
            'iOS app for solo freelancers to manage clients, projects, tasks, scheduling, and income.',
        contribution:
            'Designed and developed the native iOS MVP using SwiftUI and SwiftData, with optional iCloud synchronization considered in the architecture.',
        technologies: ['Swift', 'SwiftUI', 'SwiftData', 'iOS'],
        status: 'TestFlight',
      ),
      ProjectItem(
        title: 'Taz',
        category: 'Mobile · Open-source personal project',
        description:
            'Local-first task and habit tracker for iOS and Android, with a dark-first design.',
        contribution:
            'Implemented Flutter application screens and reusable components with a focus on simple daily workflows.',
        technologies: ['Flutter', 'Dart', 'iOS', 'Android'],
        status: 'In development',
        repoUrl: 'https://github.com/saifaboashour/taz',
      ),
      ProjectItem(
        title: 'Flutter Portfolio',
        category: 'Web · Open-source personal project',
        description:
            'Responsive portfolio built using Flutter Web and deployed on GitHub Pages.',
        contribution:
            'Implemented responsive layout, structured content, automated tests, and GitHub Actions deployment.',
        technologies: ['Flutter Web', 'Dart', 'GitHub Actions', 'Testing'],
        liveUrl: 'https://saifaboashour.github.io/flutter-portfolio/',
        repoUrl: 'https://github.com/saifaboashour/flutter-portfolio',
      ),
    ],
    skillCategories: [
      SkillCategory(
        title: 'Mobile',
        skills: ['Flutter', 'Dart', 'Bloc', 'Riverpod', 'Provider', 'GetX', 'Clean Architecture', 'Drift (SQLite)', 'Swift', 'SwiftUI', 'SwiftData', 'Kotlin'],
      ),
      SkillCategory(
        title: 'Backend & APIs',
        skills: ['Node.js', 'NestJS', 'Express', 'PHP', 'Laravel', 'REST APIs'],
      ),
      SkillCategory(
        title: 'Web frontend',
        skills: ['React', 'Next.js', 'TypeScript', 'JavaScript', 'HTML', 'CSS', 'Tailwind CSS', 'Bootstrap', 'Flutter Web'],
      ),
      SkillCategory(
        title: 'Databases & platforms',
        skills: ['PostgreSQL', 'MySQL', 'MongoDB', 'Firestore', 'SQLite', 'Supabase'],
      ),
      SkillCategory(
        title: 'Infrastructure & delivery',
        skills: ['Docker', 'Docker Compose', 'Linux / VPS', 'Nginx', 'Apache', 'PM2', 'Git', 'CI/CD', 'Azure DevOps', 'GitHub Actions', 'AWS'],
      ),
      SkillCategory(
        title: 'Architecture & quality',
        skills: ['Clean Architecture', 'State management', 'Unit testing', 'Widget testing', 'Integration / E2E testing', 'Code review', 'Debugging', 'Documentation'],
      ),
      SkillCategory(
        title: 'Cybersecurity & CTI practice',
        skills: ['Cyber Threat Intelligence', 'OSINT', 'MISP', 'n8n automation', 'IOC enrichment', 'Docker labs', 'Reverse engineering', 'Security testing'],
      ),
      SkillCategory(
        title: 'Mobile integrations',
        skills: ['Firebase', 'Push notifications', 'Maps / geolocation', 'Payments', 'In-app purchases', 'Real-time (Socket.IO)', 'App Store', 'Google Play'],
      ),
      SkillCategory(
        title: 'Collaboration & leadership',
        skills: ['Technical ownership', 'Mentoring', 'Cross-functional teamwork', 'Product delivery'],
      ),
    ],
  );
}
