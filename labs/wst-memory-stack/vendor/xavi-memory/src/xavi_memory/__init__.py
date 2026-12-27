"""Xavi Memory: multimodal model-agnostic witness-gated recurrent memory authority."""
from .memory_core import XaviMemoryAuthority
from .memory_cell import FullMemoryCell, BaseObjectArchive, assess_evidence
from .faculty import ObserverFaculty, ObserverProfile
from .container_authority import ContainerWitnessAuthority
from .learned_core import LearnedWGRNNCore
from .continual_distill import ContinualDistillationRuntime, DistillationReservoir
from .multimodal_distill import MultimodalDistillationBridge
from .meta_ingest import normalise_record, normalise_records
from .temporal_hypergraph import TemporalHypergraphStore

__all__ = [
    "XaviMemoryAuthority",
    "FullMemoryCell",
    "BaseObjectArchive",
    "assess_evidence",
    "ObserverFaculty",
    "ObserverProfile",
    "ContainerWitnessAuthority",
    "LearnedWGRNNCore",
    "ContinualDistillationRuntime",
    "DistillationReservoir",
    "MultimodalDistillationBridge",
    "normalise_record",
    "normalise_records",
    "TemporalHypergraphStore",
]
