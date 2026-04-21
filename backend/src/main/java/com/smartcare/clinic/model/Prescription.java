package com.smartcare.clinic.model;

import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import java.util.Date;
import java.util.List;

@Document(collection = "prescriptions")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Prescription {
    @Id
    private String id;

    private Long patientId;
    private Long doctorId;
    private Long appointmentId;
    private Date dateIssued;
    
    private List<Medication> medications;
    private String doctorNotes;
}
