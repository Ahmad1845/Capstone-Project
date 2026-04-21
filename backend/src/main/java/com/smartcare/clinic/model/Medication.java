package com.smartcare.clinic.model;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Medication {
    private String name;
    private String dosage;
    private String frequency;
}
