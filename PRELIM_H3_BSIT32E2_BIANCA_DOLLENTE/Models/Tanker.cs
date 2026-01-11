using PRELIM_H3_BSIT32E2_BIANCA_DOLLENTE.Models;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRELIM_H3_BSIT32E2_BIANCA_DOLLENTE.Models
{
    [Table("tanker")]
    public class Tanker
    {
        [Key]
        [Column("tanker_id")]
        public int TankerId { get; set; }

        [Column("plate_number")]
        public string PlateNumber { get; set; }

        [Column("status")]
        public string Status { get; set; }

        // Navigation property to compartments
        public ICollection<Compartment> Compartments { get; set; }
    }
}
