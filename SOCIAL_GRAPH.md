# Social Graph: Dutch Telemarketing Market

This graph represents the interconnected relationships between Regulators, Businesses, Service Providers, and the Public based on current social discussions and upcoming 2026 legislation.

```mermaid
graph TD
    %% Core Entities
    Regulators[Overheid / Regulators]
    B2C[B2C Bedrijven]
    B2B[B2B Bedrijven]
    Consumers[Consumenten / Ex-Klanten]
    ContactCenters[Facilitaire Callcenters]
    TechVendors[SaaS / AI Providers]

    %% Regulators & Rules
    Regulators -- "Nieuwe Wetgeving (1 Juli 2026)" --> B2C
    Regulators -- "Toezicht Telecommunicatiewet" --> ContactCenters
    Regulators -- "Handhaving (ACM / AP)" --> B2C

    %% Business to Consumer
    B2C -- "Huidige Klantrelatie (mag nu nog)" --> Consumers
    B2C -- "Vanaf 2026: Moet Opt-In Vragen" --> Consumers
    B2C -- "Besteedt uit aan" --> ContactCenters

    %% Contact Centers
    ContactCenters -- "Zoeken oplossingen voor" --> TechVendors
    ContactCenters -- "Bellen namens" --> B2B
    ContactCenters -- "Bellen namens" --> B2C

    %% Tech & Engineers
    TechVendors -- "Leveren AI & Compliance Tools" --> ContactCenters
    TechVendors -- "Bieden 'Opt-in' SaaS platforms" --> B2C

    %% Social Media Discussions (The 'Pain' Layer)
    Reddit((Reddit/Forums)) -. "Klachten over spam" .-> Consumers
    LinkedIn((LinkedIn)) -. "Discussie over ROI & Regels" .-> B2C
    LinkedIn -. "Engineers zoeken AI integraties" .-> TechVendors
    Twitter((Twitter/X)) -. "Publieke ophef" .-> Consumers

    %% Styling
    style Regulators fill:#e74c3c,color:#fff,stroke:#c0392b
    style B2C fill:#3498db,color:#fff,stroke:#2980b9
    style B2B fill:#3498db,color:#fff,stroke:#2980b9
    style Consumers fill:#2ecc71,color:#fff,stroke:#27ae60
    style ContactCenters fill:#f39c12,color:#fff,stroke:#d35400
    style TechVendors fill:#9b59b6,color:#fff,stroke:#8e44ad
    style Reddit fill:#333,color:#fff,stroke:#000
    style LinkedIn fill:#0077b5,color:#fff,stroke:#005582
    style Twitter fill:#1da1f2,color:#fff,stroke:#1a91da
```

## Key Market Dynamics (The "Pain & Solution" Flow)
1. **The 2026 Bottleneck**: B2C companies (blue) are about to lose their direct line to `Consumers` (green) due to the new July 2026 law ending the ex-customer exemption. 
2. **The Vendor Opportunity**: `ContactCenters` (orange) and `B2C` companies are actively looking at `TechVendors` (purple) on LinkedIn for compliance AI and Opt-in generation tools to survive the transition.
3. **Public Sentiment**: `Reddit` and `Twitter` act as the pressure cookers where consumers complain about spam, which directly fuels the `Regulators`' (red) strict enforcement.