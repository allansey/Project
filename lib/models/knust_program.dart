// data/programs_data.dart
import '../models/program.dart';

final List<KnustProgram> knustPrograms = [
  KnustProgram(
    college: "College of Agriculture and Natural Resources",
    faculties: [
      Faculty(
        name: "Faculty of Agriculture",
        departments: [
          Department(
            name: "BSc. Agriculture",
            code: "101",
            cutOff: 20,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Agriculture",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Chemistry + any TWO from: Physics, Math, Biology, General Agriculture\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Chemistry + Physics/Math + Biology/Agricultural Science\n\n"
                "Mature:\n"
                "• Age 25+ with 2 years experience\n"
                "• Diploma in Agriculture or relevant credits",
            sampleCourses: [
              "Crop Science",
              "Soil Management",
              "Agricultural Economics",
            ],
            tuition: 2658.79,
          ),
          Department(
            name: "BSc. Agricultural Biotechnology",
            code: "880",
            cutOff: 17,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Agriculture",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Chemistry + Biology + Physics/Math\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Chemistry, Biology, Physics/Math",
            sampleCourses: [
              "Genetic Engineering",
              "Plant Biotechnology",
              "Microbial Biotechnology",
            ],
            tuition: 2658.79,
          ),
          Department(
            name: "BSc. Agribusiness Management",
            code: "886",
            cutOff: 15,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Agriculture",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Science/Business/General Arts/Agriculture\n"
                "• Special: Business/Arts applicants need min B3/C in Integrated Science\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Chemistry + Physics/Math + Biology/Agricultural Science",
            sampleCourses: [
              "Agribusiness Finance",
              "Supply Chain Management",
              "Rural Sociology",
            ],
            tuition: 2658.79,
          ),
          Department(
            name: "BSc. Landscape Design and Management",
            code: "879",
            cutOff: 17,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Agriculture",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Science/General Arts/Visual Art\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Chemistry + Physics/Math + Biology/Agricultural Science",
            sampleCourses: [
              "Landscape Ecology",
              "Horticultural Design",
              "Urban Planning",
            ],
            tuition: 2658.79,
          ),
        ],
      ),
      Faculty(
        name: "Faculty of Natural Resource Management",
        departments: [
          Department(
            name: "BSc. Natural Resource Management",
            code: "108",
            cutOff: 18,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Natural Resource Management",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Chemistry + Physics/Math + Biology/Agriculture\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Chemistry + Physics + Biology/Agricultural Science\n"
                "• Must have O-Level Biology credit\n\n"
                "Diploma Holders:\n"
                "• 2+ years field experience + interview",
            sampleCourses: [
              "Conservation Biology",
              "Wildlife Management",
              "Environmental Policy",
            ],
            tuition: 2658.79,
          ),
          Department(
            name: "BSc. Forest Resources Technology",
            code: "735",
            cutOff: 24,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Natural Resource Management",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Chemistry + Physics/Math + Biology/Agriculture\n\n"
                "Mature:\n"
                "• Age 25+ with 2+ years experience\n"
                "• Interview required",
            sampleCourses: [
              "Forest Ecology",
              "Timber Harvesting",
              "Forest Conservation",
            ],
            tuition: 2658.79,
          ),
          Department(
            name: "BSc. Packaging Technology",
            code: "741",
            cutOff: 15,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Natural Resource Management",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Science/General Arts/Visual Art/Technical/Home Economics\n\n"
                "Mature:\n"
                "• Age 25+ with O-Level credits or WASSCE credits\n"
                "• Entrance exam + interview",
            sampleCourses: [
              "Packaging Materials",
              "Design Technology",
              "Quality Control",
            ],
            tuition: 2658.79,
          ),
          Department(
            name: "BSc. Aquaculture and Water Resource Management",
            code: "1045",
            cutOff: 20,
            college: "College of Agriculture and Natural Resources",
            faculty: "Faculty of Natural Resource Management",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Chemistry + Physics/Math + Biology/Agriculture\n\n"
                "Diploma Holders:\n"
                "• 2+ years field experience + interview",
            sampleCourses: [
              "Fish Nutrition",
              "Water Quality Management",
              "Aquatic Ecology",
            ],
            tuition: 2658.79,
          ),
        ],
      ),
    ],
  ),
  KnustProgram(
    college: "College of Art and Built Environment",
    faculties: [
      Faculty(
        name: "Faculty of Built Environment",
        departments: [
          Department(
            name: "BSc. Architecture",
            code: "205",
            cutOff: 7,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math + any TWO from: Technical Drawing, Physics, Visual Arts, Economics\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Three subjects from Technical/Science or Visual Art/General Art groups\n"
                "• Must pass General Paper\n\n"
                "Mature:\n"
                "• Age 25+ with portfolio\n"
                "• Entrance exam + interview",
            sampleCourses: [
              "Architectural Design",
              "Building Technology",
              "Environmental Systems",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Construction Technology and Management",
            code: "853",
            cutOff: 9,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math + any TWO from: Technical Drawing, Physics, Economics, Geography\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Math + any TWO from Physics, Chemistry, Geography, Economics\n\n"
                "Mature:\n"
                "• Age 25+ with relevant experience\n"
                "• Qualifying exam + interview",
            sampleCourses: [
              "Construction Methods",
              "Project Management",
              "Building Services",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Quantity Surveying and Construction Economics",
            code: "854",
            cutOff: 9,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math + any TWO from: Chemistry, Economics, Geography, Technical Drawing\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Math + any TWO from Physics, Chemistry, Geography, Economics\n\n"
                "Mature:\n"
                "• Age 25+ with relevant experience\n"
                "• Qualifying exam + interview",
            sampleCourses: [
              "Cost Estimation",
              "Contract Administration",
              "Construction Economics",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Development Planning",
            code: "306",
            cutOff: 9,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Geography, Economics, Government, Mathematics, Business subjects\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Economics, Geography, Government\n\n"
                "Mature:\n"
                "• Age 25+ with relevant experience\n"
                "• Interview required",
            sampleCourses: [
              "Urban Planning",
              "Regional Development",
              "Planning Law",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Human Settlement Planning",
            code: "748",
            cutOff: 10,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Geography + TWO from Economics, Government, Mathematics, Art subjects\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Economics, Geography, Government\n\n"
                "Mature:\n"
                "• Age 25+ with HND/diploma + 5 years experience\n"
                "• Qualifying exam",
            sampleCourses: [
              "Housing Policy",
              "Settlement Design",
              "Infrastructure Planning",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Land Economy",
            code: "307",
            cutOff: 8,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Economics, Geography, Accounting, Government\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Economics, Geography + one relevant subject\n\n"
                "Diploma Holders:\n"
                "• HND in Estate Management with 70%+ CWA for Year 2 entry",
            sampleCourses: [
              "Land Valuation",
              "Property Law",
              "Real Estate Finance",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Real Estate",
            code: "877",
            cutOff: 9,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Built Environment",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Economics, Geography, Accounting, Government\n\n"
                "Mature:\n"
                "• Age 25+ with diploma in Estate Management\n"
                "• Interview required",
            sampleCourses: [
              "Property Management",
              "Real Estate Investment",
              "Housing Studies",
            ],
            tuition: 2150.05,
          ),
        ],
      ),
      Faculty(
        name: "Faculty of Art",
        departments: [
          Department(
            name: "BA. Communication Design",
            code: "744",
            cutOff: 11,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Graphic Design + General Knowledge in Art + ICT + Visual Arts elective\n\n"
                "Mature:\n"
                "• Age 25+ with 3+ years experience\n"
                "• Practical exam + interview",
            sampleCourses: [
              "Typography",
              "Digital Imaging",
              "Brand Identity Design",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BA. Integrated Rural Art and Industry",
            code: "303",
            cutOff: 15,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, Home Economics, Technical, Science\n\n"
                "Mature:\n"
                "• Age 25+ with 3+ years experience\n"
                "• Portfolio review + practical exam",
            sampleCourses: [
              "Craft Development",
              "Rural Industry",
              "Product Design",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BA. Publishing Studies",
            code: "304",
            cutOff: 12,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, General Arts, Business, Home Economics\n\n"
                "Mature:\n"
                "• Age 25+ with 5+ years experience\n"
                "• Practical exam + interview",
            sampleCourses: ["Editing", "Book Design", "Digital Publishing"],
            tuition: 2150.05,
          ),
          Department(
            name: "BA. Metal Product Design Technology",
            code: "1373",
            cutOff: 16,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, Home Economics, Technical, Science\n\n"
                "HND Holders:\n"
                "• May enter Year 2 or 3 based on interview",
            sampleCourses: [
              "Metal Forming",
              "Jewelry Design",
              "Industrial Design",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Textile Design and Technology",
            code: "1276",
            cutOff: 13,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, Home Economics, Technical, Science\n\n"
                "HND Holders:\n"
                "• May enter Year 2 or 3 based on interview",
            sampleCourses: [
              "Textile Printing",
              "Fabric Structure",
              "Color Theory",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BFA. Fine Art and Curatorial Practice",
            code: "301",
            cutOff: 16,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: General Knowledge in Art + TWO Visual Arts subjects\n\n"
                "Mature:\n"
                "• Age 25+ with 3+ years experience\n"
                "• Portfolio review + interview",
            sampleCourses: [
              "Art History",
              "Curatorial Studies",
              "Studio Practice",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Fashion Design",
            code: "192",
            cutOff: 11,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, Home Economics, Technical, Science\n\n"
                "HND Holders:\n"
                "• May enter Year 2 or 3 based on interview",
            sampleCourses: [
              "Fashion Illustration",
              "Pattern Making",
              "Fashion Marketing",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BFA. Ceramics",
            code: "1445",
            cutOff: 23,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, Home Economics, General Arts\n\n"
                "HND Holders:\n"
                "• May enter Year 2 or 3 based on interview",
            sampleCourses: [
              "Ceramic Materials",
              "Kiln Technology",
              "Sculptural Ceramics",
            ],
            tuition: 2150.05,
          ),
          Department(
            name: "BSc. Ceramics Technology",
            code: "1444",
            cutOff: 23,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Art",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Visual Arts, Science, Technical\n\n"
                "Mature:\n"
                "• Age 25+ with relevant experience\n"
                "• Interview + practical exam",
            sampleCourses: [
              "Ceramic Engineering",
              "Glaze Chemistry",
              "Industrial Ceramics",
            ],
            tuition: 2150.05,
          ),
        ],
      ),
      Faculty(
        name: "Faculty of Educational Studies",
        departments: [
          Department(
            name: "B.Ed. Junior High School Education",
            code: "1415",
            cutOff: 15,
            college: "College of Art and Built Environment",
            faculty: "Faculty of Educational Studies",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE relevant to specialization\n"
                "• Options: Math, Science, ICT, Agric Science, History, Visual Arts, Geography\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: THREE subjects relevant to specialization",
            sampleCourses: [
              "Educational Psychology",
              "Curriculum Development",
              "Subject Methods",
            ],
            tuition: 2150.05,
          ),
        ],
      ),
    ],
  ),
  // Other colleges continue here (Engineering, Health Sciences, etc.)
  // Continuing from previous code...
  KnustProgram(
    college: "College of Engineering",
    faculties: [
      Faculty(
        name: "Faculty of Civil and Geo-Engineering",
        departments: [
          Department(
            name: "BSc. Civil Engineering",
            code: "208",
            cutOff: 7,
            college: "College of Engineering",
            faculty: "Faculty of Civil and Geo-Engineering",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Math, Physics, Chemistry\n\n"
                "Mature:\n"
                "• Age 25+ with Physics/Math background\n"
                "• Entrance exam",
            sampleCourses: [
              "Structural Analysis",
              "Geotechnical Engineering",
              "Transportation Engineering",
            ],
            tuition: 3688.04,
          ),
          Department(
            name: "BSc. Geological Engineering",
            code: "737",
            cutOff: 8,
            college: "College of Engineering",
            faculty: "Faculty of Civil and Geo-Engineering",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry/Geography\n\n"
                "Special: Without Chemistry requires B3 in Integrated Science",
            sampleCourses: [
              "Mineral Exploration",
              "Geohazards",
              "Petroleum Geology",
            ],
            tuition: 3688.04,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "Faculty of Electrical and Computer Engineering",
        departments: [
          Department(
            name: "BSc. Biomedical Engineering",
            code: "871",
            cutOff: 6,
            college: "College of Engineering",
            faculty: "Faculty of Electrical and Computer Engineering",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Biology/Chemistry\n\n"
                "HND Holders:\n"
                "• 2nd Class Lower in Biomedical/Electrical Engineering",
            sampleCourses: [
              "Medical Instrumentation",
              "Biomechanics",
              "Clinical Engineering",
            ],
            tuition: 3688.04,
          ),
          Department(
            name: "BSc. Computer Engineering",
            code: "212",
            cutOff: 6,
            college: "College of Engineering",
            faculty: "Faculty of Electrical and Computer Engineering",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry/ICT/Electronics",
            sampleCourses: [
              "Microprocessor Systems",
              "Embedded Systems",
              "Computer Networks",
            ],
            tuition: 3688.04,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "Faculty of Mechanical and Chemical Engineering",
        departments: [
          Department(
            name: "BSc. Chemical Engineering",
            code: "207",
            cutOff: 7,
            college: "College of Engineering",
            faculty: "Faculty of Mechanical and Chemical Engineering",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry\n\n"
                "Special: Without Chemistry requires B3 in Integrated Science",
            sampleCourses: [
              "Process Design",
              "Thermodynamics",
              "Reaction Engineering",
            ],
            tuition: 3688.04,
          ),
          Department(
            name: "BSc. Mechanical Engineering",
            code: "211",
            cutOff: 7,
            college: "College of Engineering",
            faculty: "Faculty of Mechanical and Chemical Engineering",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry/Technical subjects\n\n"
                "Mature:\n"
                "• Age 25+ with 3+ years experience",
            sampleCourses: [
              "Machine Design",
              "Fluid Mechanics",
              "Heat Transfer",
            ],
            tuition: 3688.04,
          ),
          // Other departments...
        ],
      ),
    ],
  ),
  KnustProgram(
    college: "College of Health Sciences",
    faculties: [
      Faculty(
        name: "Faculty of Allied Health Sciences",
        departments: [
          Department(
            name: "BSc. Medical Laboratory Science",
            code: "106",
            cutOff: 7,
            college: "College of Health Sciences",
            faculty: "Faculty of Allied Health Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n\n"
                "Diploma Holders:\n"
                "• Placement in Year 2/3 based on qualification\n"
                "• 2+ years experience + interview",
            sampleCourses: [
              "Clinical Biochemistry",
              "Hematology",
              "Microbiology",
            ],
            tuition: 3408.04,
          ),
          Department(
            name: "BSc. Physiotherapy and Sports Science",
            code: "1370",
            cutOff: 12,
            college: "College of Health Sciences",
            faculty: "Faculty of Allied Health Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n\n"
                "Diploma Holders:\n"
                "• Relevant diploma with 3+ years experience → Year 2",
            sampleCourses: [
              "Exercise Physiology",
              "Rehabilitation Science",
              "Sports Injury Management",
            ],
            tuition: 3408.04,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "School of Nursing and Midwifery",
        departments: [
          Department(
            name: "BSc. Nursing",
            code: "531",
            cutOff: 7,
            college: "College of Health Sciences",
            faculty: "School of Nursing and Midwifery",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n"
                "Restriction: Home Economics students not eligible\n\n"
                "Top-Up:\n"
                "• Registered Nurse with Diploma + 2 years experience",
            sampleCourses: [
              "Medical-Surgical Nursing",
              "Community Health",
              "Nursing Ethics",
            ],
            tuition: 3408.04,
          ),
          Department(
            name: "BSc. Midwifery",
            code: "952",
            cutOff: 8,
            college: "College of Health Sciences",
            faculty: "School of Nursing and Midwifery",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n"
                "Restriction: Females only\n\n"
                "Top-Up:\n"
                "• Registered Midwife with Diploma + 2 years experience",
            sampleCourses: [
              "Maternal Health",
              "Neonatal Care",
              "Reproductive Health",
            ],
            tuition: 3408.04,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "School of Medicine and Dentistry",
        departments: [
          Department(
            name: "Human Biology (Medicine) MBChB",
            code: "105",
            cutOff: 6,
            college: "College of Health Sciences",
            faculty: "School of Medicine and Dentistry",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n\n"
                "Interview: Required for shortlisted candidates\n"
                "Duration: 3-year clinical program after base degree",
            sampleCourses: ["Human Anatomy", "Pathology", "Clinical Medicine"],
            tuition: 4408.04,
          ),
          Department(
            name: "Bachelor of Dental Surgery",
            code: "802",
            cutOff: 6,
            college: "College of Health Sciences",
            faculty: "School of Medicine and Dentistry",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n\n"
                "Note: Fee-paying only",
            sampleCourses: ["Oral Anatomy", "Dental Materials", "Oral Surgery"],
            tuition: 4408.04,
          ),
        ],
      ),
      // Other faculties...
    ],
  ),
  KnustProgram(
    college: "College of Humanities and Social Sciences",
    faculties: [
      Faculty(
        name: "Faculty of Law",
        departments: [
          Department(
            name: "Bachelor of Laws (LLB)",
            code: "532",
            cutOff: 6,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Law",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from General Arts, Business, Visual Arts, Science\n\n"
                "Mature:\n"
                "• Age 25+ (non-degree holders)\n"
                "• Entrance exam + interview\n"
                "Duration: 4 years",
            sampleCourses: [
              "Constitutional Law",
              "Contract Law",
              "Criminal Law",
            ],
            tuition: 4408.04,
          ),
          Department(
            name: "LLB (Degree Holders)",
            code: "747",
            cutOff: null,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Law",
            entryRequirements:
                "Requires:\n"
                "• First degree in any discipline\n"
                "• Entrance exam + interview\n"
                "Duration: 3 years (Parallel mode)\n"
                "Note: Fee-paying only",
            sampleCourses: [
              "Advanced Constitutional Law",
              "Legal Research Methods",
              "International Law",
            ],
            tuition: 4408.04,
          ),
        ],
      ),
      Faculty(
        name: "Faculty of Social Sciences",
        departments: [
          Department(
            name: "BA. Economics",
            code: "795",
            cutOff: 10,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math + TWO from Arts/Business/Science\n\n"
                "A-Level:\n"
                "• O-Level: 5 credits including English, Math\n"
                "• A-Level: Economics, Math + one relevant subject",
            sampleCourses: [
              "Microeconomics",
              "Econometrics",
              "Development Economics",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. Political Studies",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Comparative Politics",
              "International Relations",
              "Political Theory",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. History",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Introduction to History",
              "Research Methods",
              "Civilisation",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. English",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Creative Writing",
              "literary theory",
              "World Literature",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. Geography and Rural Development",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Human Geography",
              "Geographica Information Systems",
              "Rural Development",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. French and Francophone Studies",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Intercultural Communication",
              "French",
              "Literary analysis",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. Linguistics",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Morphology",
              "Phonetics and Phonology",
              "Syntax, Semantics and Pragmatics",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. Media and Communication Studies",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Mass Communication",
              "Journalism",
              "Public Relations",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BA. Sociology and Social Work",
            code: "791",
            cutOff: 9,
            college: "College of Humanities and Social Sciences",
            faculty: "Faculty of Social Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: History/Government + relevant subjects",
            sampleCourses: [
              "Political Sociology",
              "Sociology of Health",
              "Research Methods",
            ],
            tuition: 1635.05,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "KNUST School of Business",
        departments: [
          Department(
            name: "BSc. Business Administration (Accounting/Banking & Finance)",
            code: "1274",
            cutOff: 7,
            college: "College of Humanities and Social Sciences",
            faculty: "KNUST School of Business",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Business, General Arts, Science\n\n"
                "Professional:\n"
                "• ACCA/ICA holders admitted to Year 1\n"
                "• HND holders (2nd Class Lower+) to Year 2/3 after interview",
            sampleCourses: [
              "Financial Accounting",
              "Corporate Finance",
              "Investment Analysis",
            ],
            tuition: 1635.05,
          ),
          Department(
            name:
                "BSc. Business Administration (Logistics and Supply Chain Management)",
            code: "1274",
            cutOff: 7,
            college: "College of Humanities and Social Sciences",
            faculty: "KNUST School of Business",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Business, General Arts, Science\n\n"
                "Professional:\n"
                "• ACCA/ICA holders admitted to Year 1\n"
                "• HND holders (2nd Class Lower+) to Year 2/3 after interview",
            sampleCourses: [
              "Operations Research",
              "Procurement Management",
              "Investment Analysis",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BSc. Hospitality and Tourism Management",
            code: "191",
            cutOff: 10,
            college: "College of Humanities and Social Sciences",
            faculty: "KNUST School of Business",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Business, General Arts, Science, Vocational",
            sampleCourses: [
              "Tourism Planning",
              "Hotel Operations",
              "Event Management",
            ],
            tuition: 1635.05,
          ),
        ],
      ),
    ],
  ),
  KnustProgram(
    college: "College of Science",
    faculties: [
      Faculty(
        name: "Faculty of Biosciences",
        departments: [
          Department(
            name: "BSc. Biochemistry",
            code: "102",
            cutOff: 9,
            college: "College of Science",
            faculty: "Faculty of Biosciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry + Physics/Math\n\n"
                "HND Holders:\n"
                "• 2nd Class Upper → Year 3\n"
                "• 2nd Class Lower → Year 2",
            sampleCourses: [
              "Enzymology",
              "Metabolic Biochemistry",
              "Molecular Biology",
            ],
            tuition: 2658.75,
          ),
          Department(
            name: "BSc. Food Science and Technology",
            code: "203",
            cutOff: 7,
            college: "College of Science",
            faculty: "Faculty of Biosciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Electronics\n\n"
                "Mature:\n"
                "• Age 25+ with relevant background\n"
                "• Entrance exam",
            sampleCourses: [
              "Food Chemistry",
              "Microbiology of Food",
              "Food engineering",
            ],
            tuition: 1635.05,
          ),
          Department(
            name: "BSc. Dietetics",
            code: "203",
            cutOff: 7,
            college: "College of Science",
            faculty: "Faculty of Biosciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Electronics\n\n"
                "Mature:\n"
                "• Age 25+ with relevant background\n"
                "• Entrance exam",
            sampleCourses: ["Food Chemistry", "Nutrition", "Food engineering"],
            tuition: 1635.05,
          ),
          Department(
            name: "BSc. Biological Sciences",
            code: "203",
            cutOff: 7,
            college: "College of Science",
            faculty: "Faculty of Biosciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Electronics\n\n"
                "Mature:\n"
                "• Age 25+ with relevant background\n"
                "• Entrance exam",
            sampleCourses: ["Anatomy", "Genetics", "Ecology"],
            tuition: 1635.05,
          ),
          Department(
            name: "Doctor of Optometry (OD)",
            code: "203",
            cutOff: 7,
            college: "College of Science",
            faculty: "Faculty of Biosciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Electronics\n\n"
                "Mature:\n"
                "• Age 25+ with relevant background\n"
                "• Entrance exam",
            sampleCourses: [
              "Visual Systems Analysis",
              "Patient care",
              "Human Anatomy",
            ],
            tuition: 1635.05,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "Faculty of Physical and Computational Sciences",
        departments: [
          Department(
            name: "BSc. Mathematics",
            code: "202",
            cutOff: 15,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Biology",
            sampleCourses: [
              "Abstract Algebra",
              "Real Analysis",
              "Numerical Methods",
            ],
            tuition: 1908.79,
          ),
          Department(
            name: "BSc. Chemistry",
            code: "202",
            cutOff: 15,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Biology",
            sampleCourses: [
              "Organic Chemistry",
              "Inorganic Chemistry",
              "BioChemistry",
            ],
            tuition: 1908.79,
          ),
          Department(
            name: "BSc. Actuarial Science",
            code: "750",
            cutOff: 10,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math + any TWO electives\n\n"
                "HND Holders:\n"
                "• 2nd Class Lower in Math/Stats/Economics",
            sampleCourses: [
              "Risk Theory",
              "Financial Mathematics",
              "Insurance Models",
            ],
            tuition: 1908.79,
          ),
          Department(
            name: "BSc. Computer Science",
            code: "750",
            cutOff: 10,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math + any TWO electives\n\n"
                "HND Holders:\n"
                "• 2nd Class Lower in Math/Stats/Economics",
            sampleCourses: [
              "Data Structures",
              "C++ Language",
              "Computer Networks",
            ],
            tuition: 1908.79,
          ),
          Department(
            name: "BSc. Physics",
            code: "202",
            cutOff: 15,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Biology",
            sampleCourses: [
              "Nuclear and Atomic Physics",
              "Wave Phenomena",
              "Electricy and Magnetism",
            ],
            tuition: 1908.79,
          ),
          Department(
            name: "BSc. Statistics",
            code: "202",
            cutOff: 15,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Biology",
            sampleCourses: [
              "Data Analysis",
              "Real Analysis",
              "Numerical Methods",
            ],
            tuition: 1908.79,
          ),
          Department(
            name: "BSc. Information Technology",
            code: "202",
            cutOff: 15,
            college: "College of Science",
            faculty: "Faculty of Physical and Computational Sciences",
            entryRequirements:
                "WASSCE/SSSCE:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Math, Physics + Chemistry/Biology",
            sampleCourses: [
              "System Analysis and Design",
              "IT support Management",
              "Cybersecurity",
            ],
            tuition: 1908.79,
          ),
          // Other departments...
        ],
      ),
    ],
  ),
  KnustProgram(
    college: "Obuasi Campus",
    faculties: [
      Faculty(
        name: "Engineering Programs",
        departments: [
          Department(
            name: "BSc. Civil Engineering (Obuasi Campus)",
            code: "1420",
            cutOff: 11,
            college: "Obuasi Campus",
            faculty: "Faculty of Engineering",
            entryRequirements:
                "Same as Main Campus:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry",
            sampleCourses: [
              "Structural Design",
              "Hydraulics",
              "Construction Management",
            ],
            tuition: 3408.04,
          ),
          Department(
            name: "BSc. Electrical/Electronic Engineering (Obuasi Campus)",
            code: "199",
            cutOff: 10,
            college: "Obuasi Campus",
            faculty: "Faculty of Engineering",
            entryRequirements:
                "Same as Main Campus:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Physics, Math, Chemistry/Electronics",
            sampleCourses: [
              "Circuit Theory",
              "Power Systems",
              "Control Systems",
            ],
            tuition: 3408.04,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "Health Sciences Programs",
        departments: [
          Department(
            name: "BSc. Nursing (Obuasi Campus)",
            code: "1483",
            cutOff: 12,
            college: "Obuasi Campus",
            faculty: "Faculty of Health Sciencs",
            entryRequirements:
                "Same as Main Campus:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math",
            sampleCourses: [
              "Pediatric Nursing",
              "Mental Health Nursing",
              "Nursing Research",
            ],
            tuition: 3408.04,
          ),
          Department(
            name: "BSc. Midwifery (Obuasi Campus)",
            code: "1484",
            cutOff: 13,
            college: "Obuasi Campus",
            faculty: "Faculty of Health Science",
            entryRequirements:
                "Same as Main Campus:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry, Physics/Math\n"
                "Restriction: Females only",
            sampleCourses: [
              "Midwifery Practice",
              "Perinatal Care",
              "Women's Health",
            ],
            tuition: 3408.04,
          ),
        ],
      ),
      Faculty(
        name: "Business Programs",
        departments: [
          Department(
            name:
                "BSc. Business Administration (HRM/Management) (Obuasi Campus)",
            code: "1431",
            cutOff: 15,
            college: "Obuasi Campus",
            faculty: "Faculty of Business",
            entryRequirements:
                "Same as Main Campus:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: THREE from Business, Arts, Science",
            sampleCourses: [
              "Organizational Behavior",
              "Human Resource Development",
              "Strategic Management",
            ],
            tuition: 3408.04,
          ),
          // Other departments...
        ],
      ),
      Faculty(
        name: "Science Programs",
        departments: [
          Department(
            name: "BSc. Environmental Science (Obuasi Campus)",
            code: "1422",
            cutOff: 19,
            college: "Obuasi Campus",
            faculty: "Faculty ofScience",
            entryRequirements:
                "Same as Main Campus:\n"
                "• Core: English, Math, Integrated Science\n"
                "• Electives: Biology, Chemistry + Physics/Math/Agriculture",
            sampleCourses: [
              "Environmental Impact Assessment",
              "Conservation Biology",
              "Pollution Control",
            ],
            tuition: 3408.04,
          ),
        ],
      ),
    ],
  ),
];
