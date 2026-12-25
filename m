Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196890;
	b=AsBjqH6spz9wXUnkjIXZw7b3zTAftsX0diTdR/5GJIGbRpGIp8nbe7dg5LCuoF0tizkM
	 t0I5LVHRXXIv1mn4df928P1yj9871/SaPW+Vf/M1Gixr+8m12/oHakJUw09Bn41cDieYu
	 t9OpOV1IVJ5S+z/jmTEoR9hFZVKrAKGqnUFEWuxpxxKMIjmFDeXpfx0RrB/ITLDTK21ll
	 +P4FI3WJhYCwoqwzCVl+9b2ZRYeiOlcGHESNVN5TPFlfP1wQsZyrtUVW3163oYubcALFq
	 woqjGsFRpS9GbJkDBUsIcImIcEaRLdgrFXdiqTQoXyM32KlSqWU6r5/NhpIYP4e1bxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nI4mrmAqluGja+7kUVnbIPYcgrWCNUkq9jwshTUqxGs=;
	b=LLi0HwSMBEOAb4gvsPAknYzpiL3tsDbg8DterfkgzFxyCOBDQk/+kq64M0Ukkt3eSaJO
	 AkbEkJyQATRQN0BMivaH9evk3wCKsiYXOAx4/Vz7EYjfQpwe6sACs2Wi6j+UkZQVmXC7d
	 OYBpEd/ulrm8t5vo43svYyS3Bi5S1twjRQy/WbAmQDkTNnf+vQxnWbGuzYcvsFLRBcHE1
	 yLONKdVsNolLIGutN6NT15peZwwf5Ck4uWVfbSaw5ZFW+qX1MtDV320weQ3dUULb8wUGt
	 teCSlOjJvKv4x/W5EbKFtdOeKkfreqqYg4I74efBxWM/Ej2fXH5esmBvSTpwawJiQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cTZ1Wayc;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82CB606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 11:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cTZ1Wayc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=nI
	4mrmAqluGja+7kUVnbIPYcgrWCNUkq9jwshTUqxGs=; b=cTZ1WayciSp9Ss14vQ
	ZrJJ7a5CmfQrQauqG6EUrp4xWmF9G5CcnyA2UM50LJzMvY+FDiDqMXyOP1FEYtlJ
	wi8g/rWuU9DxFjo2EE/d5wGfhygLmb9QWeIOVdQXMezJPWskq682svu1CFh9W7eX
	1MnuEBr61g4VqpLfAyjNkpwkg=
Received: from shaos-yushu.wingtecher.com (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3faRnTi5rjmxYNw--.46192S2;
	Fri, 25 Dec 2026 19:07:20 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: anthony.l.nguyen@intel.com
Cc: przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	Shawn Shao <shawnq1@163.com>
Subject: [PATCH net] i40e: map RDMA vector zero to its head register
Date: Fri, 25 Dec 2026 11:07:19 +0000
Message-Id: <20261225110719.158631-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgA3faRnTi5rjmxYNw--.46192S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1rKr4UXF4DCFWDGFWrAFb_yoWrGFW7pr
	4Ut345ur4ktr42vrs5JF4q9F1Yk34kt342kanagws5uFZ5t3WkAFyxKFy3Zry3ArWvqry3
	tw1DurZ3u3WUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piqXdUUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8ggUImsuTmjFJAAA3O

A VF with RDMA client support can send VIRTCHNL_OP_CONFIG_RDMA_IRQ_MAP
with a valid CEQ and v_idx=0. The vector check accepts zero, but the RDMA
path computes the VPINT_LNKLSTN index with vector_id - 1. For VF 1 with four
MSI-X vectors, unsigned underflow maps vector 0 to register 0x25008, the last
LNKLSTN entry belonging to VF 0. A VF can therefore alter another VF's
queue-list head while configuring or releasing an RDMA interrupt map.

Use VPINT_LNKLST0(vf_id) for vector 0 and retain the existing per-VF
LNKLSTN stride for nonzero vectors. Apply the same mapping during configure
and release. An isolated register model checks the accepted vector and both
addresses; the i40e object builds successfully.

Fixes: e3219ce6a775 ("i40e: Add support for client interface for IWARP driver")

---
Tested: The i40e object builds. A deterministic register-macro model verifies that accepted v_idx=0 selects VF 0 LNKLSTN register 0x25008 for VF 1 before the fix and VF 1 LNKLST0 register 0x2a804 after the fix.
Reproduction material: https://gist.github.com/shaos26/b6e23907b56a82449dca4456d35ccc1a

drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c | 23 ++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
index 74b6c0ed8480..3072d7828036 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_virtchnl_pf.c
@@ -296,6 +296,17 @@ static inline bool i40e_vc_isvalid_vector_id(struct i40e_vf *vf, u32 vector_id)
 	return vector_id < pf->hw.func_caps.num_msix_vectors_vf;
 }
 
+static u32 i40e_vc_vpint_lnklist_reg(struct i40e_vf *vf, u32 vector_id)
+{
+	struct i40e_pf *pf = vf->pf;
+	u32 msix_vf = pf->hw.func_caps.num_msix_vectors_vf;
+
+	if (!vector_id)
+		return I40E_VPINT_LNKLST0(vf->vf_id);
+
+	return I40E_VPINT_LNKLSTN((msix_vf - 1) * vf->vf_id + vector_id - 1);
+}
+
 /***********************vf resource mgmt routines*****************/
 
 /**
@@ -503,13 +514,13 @@ static void i40e_release_rdma_qvlist(struct i40e_vf *vf)
 			next_q_type = FIELD_GET(I40E_VPINT_CEQCTL_NEXTQ_TYPE_MASK,
 						reg);
 
-			reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
+			reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
 			reg = (next_q_index &
 			       I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK) |
 			       (next_q_type <<
 			       I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_SHIFT);
 
-			wr32(hw, I40E_VPINT_LNKLSTN(reg_idx), reg);
+			wr32(hw, reg_idx, reg);
 		}
 	}
 	kfree(vf->qvlist_info);
@@ -571,12 +582,12 @@ i40e_config_rdma_qvlist(struct i40e_vf *vf,
 
 		vf->qvlist_info->qv_info[i] = *qv_info;
 
-		reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
+		reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
 		/* We might be sharing the interrupt, so get the first queue
 		 * index and type, push it down the list by adding the new
 		 * queue on top. Also link it with the new queue in CEQCTL.
 		 */
-		reg = rd32(hw, I40E_VPINT_LNKLSTN(reg_idx));
+		reg = rd32(hw, reg_idx);
 		next_q_idx = FIELD_GET(I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK,
 				       reg);
 		next_q_type = FIELD_GET(I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_MASK,
@@ -591,12 +602,12 @@ i40e_config_rdma_qvlist(struct i40e_vf *vf,
 			(next_q_idx << I40E_VPINT_CEQCTL_NEXTQ_INDX_SHIFT));
 			wr32(hw, I40E_VPINT_CEQCTL(reg_idx), reg);
 
-			reg_idx = ((msix_vf - 1) * vf->vf_id) + (v_idx - 1);
+			reg_idx = i40e_vc_vpint_lnklist_reg(vf, v_idx);
 			reg = (qv_info->ceq_idx &
 			       I40E_VPINT_LNKLSTN_FIRSTQ_INDX_MASK) |
 			       (I40E_QUEUE_TYPE_PE_CEQ <<
 			       I40E_VPINT_LNKLSTN_FIRSTQ_TYPE_SHIFT);
-			wr32(hw, I40E_VPINT_LNKLSTN(reg_idx), reg);
+			wr32(hw, reg_idx, reg);
 		}
 
 		if (qv_info->aeq_idx != I40E_QUEUE_INVALID_IDX) {

