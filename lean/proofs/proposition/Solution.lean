-- trureturing-ref: a048d8df6ec9081362fe6a98f532ba58695ff1e5
import Target
import D5.S3.Arith.AgamaCompleteSubsetCount.Refutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.Arith.AgamaCompleteSubsetCount.claim
  exact D5.S3.Arith.AgamaCompleteSubsetCount.result
