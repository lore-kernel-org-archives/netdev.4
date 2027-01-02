Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850942;
	b=AGHM5rZ+u55f9EqbhbL3/O2jDBIoxfbGoC6mlefCtG/fp7pE/9i0+SfziQvGl5xNL5gG
	 zBDTgRnopjkbMcGu6+c3s+yw3COglM5zhDz06ZpCDX+lh0Z2OD+gv53tLtSbrgwyZpmPx
	 McKByjWtW5SXuSPKhRDbKCgWX9OWDgP4D5VBc9AYi/Bz0b9/QHcA83gej/Gx4ZqvEXMzD
	 zxHrVmyp48iciMFgOlmO+V7vQZ/LeVOUduR9+g+BX6ecgpm7f5dKWOAhh6wKbVF8YHktP
	 cx2IDGp1VEl2KK91sTnTFOjqvr+cuvROMwz5btyIbDTbUS/ceKZqGMIoivdF2Mie48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850942;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GeajV0bLWDDacQ8421KU/0HNO22LalO3o1oVTAdNeZE=;
	b=ia4y6QWANWL+kAtOPK/2LJi5+3dtXwRUwyJF1obmpNEERMF+iAleCGUQQvqADVTkzEfp
	 6YH/AZWRp+e+CdpqBdD06V2oMfp1LtIfffZY3rHOOaa4lAWSxGzKlICPDfx7+QABVZW2n
	 OURYuTtaC5Z1WkMnVh0YuoGCgEIMiBwOrrk4XU52XdpkBQpTINXnj6HjwWoTiLVL4JW6y
	 QF4XSzt4YETsnQ1PLtNv+r6+Smj9+u3a+CYeNcAeubHK9Ttp5QqFWRthTvgEmiE25Vu1m
	 e6aNHHvaFkCRbju8CdaVf2otSYyy3PGt149n3AYRfm/Sfys3MAm+8JVegQcl/E8b8yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t4t.net;
	spf=pass smtp.mailfrom=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=qgv4zgIe;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ldfCmJOU;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8503E606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 00:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8503E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t4t.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=qgv4zgIe;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ldfCmJOU
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id B29ABEC02CE
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:49:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 01 Jan 2027 19:49:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1798850940; x=1798937340; bh=GeajV0bLWDDacQ8421KU/
	0HNO22LalO3o1oVTAdNeZE=; b=qgv4zgIeCVrtRoiKWd5lpCWE37VQstWYCvuUr
	48QtEVZ3L0ZiSTOtj/gmn7ErOPJJGZ4f80v6FqXmeX8mSW5pYYFA5ewqA1MFQCAI
	sI5s9is9fxYgDgSGx3KHPd0QwA+CjtXBIR6e6izAR9RrIJFVVbA3ss6rBCPghdJb
	uaZQDl1y3X3CiNCJgaZI7XFnlTdRLqU8hlFI0PKu8vX3C5QVv4cB+yKA9SGi/4d3
	Nd+WzUj3FveabwxoOhery+yuHU6pLGMdXXx4BYS6+D5Liitdd+X0TSTlP6AT/hFs
	rKKOoTLgaI1EYRznIY3894oh4EfEBgnUS3iEM2k4Tva/JXQKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798850940; x=1798937340; bh=GeajV0bLWDDacQ8421KU/0HNO22LalO3o1o
	VTAdNeZE=; b=ldfCmJOUf6Zj7+0hHEttOnemH66D8nEFt4OEbpN8iEB4Avg2GB2
	mVdHcUdSxPhrpAQtBeR2/Dn+Abarg4G03aiWH571c7C+tsZBlR1r8KCp8Pa1tUgX
	prpXF6P0AjctjW9QClcchJIZKjzM4gWGgfEjA3DX9OdbI4FiBBr3BB/b23iDzQ2+
	CqgwMiX5IeP4zdTgw8R8BApHXttugb7auW22uPkAIDIdD55F1n7dvBp3e/ZcqB+Z
	BKmAcu8WKw6rBJAgTsvMeHcLhoy20+7zC7Rx70mQO1u4uWSVXE+Igqv4R5ERx4CY
	wyhjnb+/cfyc0k7IEDKQ9x5oyTU0b2lAevw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798850940; d=t4t.net;
	mf=PGVsbGllQHQ0dC5uZXQ+; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:1wvjKIC0BaKQLzLe3/sd9UAVhbZFQJQtA3ZSmCUkNNCv87v
	OFPAaalOSVYBDj26heSKx5TN5S8BOU6cWQPwTn5/GIUtJFfwORRk0WlTTrfp6s9j
	hJNGuEkR4WwcJE1O2QhLen3fGAWuNr/KKiXErx1EWvwiuwwmRGKzk559zAJxxST3
	JxSHWgTTaDWW/OiZ/XTqv5WjMS0IzT3HS3DrCaOt4nyYIvSOFaDGZ506JOseYqEi
	WeeAlgysCtXvoklX8oBYq/84l7GptrC4Ke3iUsFnsanLUmT56mFUofQg5xmvhZFG
	VbhO4HS48bre+OXFXsinlhoktvBMKKuJu88idMA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:C5OD53Sbp2iSHh4QoTY/OoqmIElpp0Vjq1lUToQbMIc=:G4pbiDCVMndj5M0u7toongabHZJQR+i7N2jO6ZBkAcY=;
X-ME-Sender: <xms:e0k4a5QQR21q_5VeBBKfCTj0g-74ze2inbrwDJus-fq9UjsDNCdtcg>
    <xme:e0k4a5SmBGYuoXYiD1r9r2pNFuVl_uuWfgpMM0ZeNy1AFjhd5RTozxup-tuKhkxtw
    nJPNK9BSagVsNUWbIsAWr_5RY79hwCHXteXBEqB6G2AS_TCCLQJqg>
X-ME-Received: <xmr:e0k4a83v_R5lBAK-xx4Z93fE52kfo3YPfqflY5ncpr3mZqx7aGJmEW1gFH_76E0MWz1Tr1Std9-YmNcQqRikV5PhEt8eNTYZyDumDh8bA_EW4bTD-Q>
X-ME-Proxy-Cause: dmFkZTFSNtQ1JOYtYv9pchJ1HVnCQFjlhOw+9aSXkxT9EuZ13vjZGc9sqLab1b3h7N9S5W
    m8N+/OfQSPcXIVs9t+wy0U/VY6fc1L3q8r6Ja2yHPpuI2vTcdv8cfaPW8VyRM/0413vWQy
    sPQFqe1nWo1YH7oPUV6ete0dy2r0JaIDg/yW/RBm5PeVv4V6twBa21BTkeFMf5DJXf7Mcn
    i+rN65DH7ds+s/mrFrBeJnVB20Iaf3F6jGLWXuddR6b7juM0iPIzccG4dL9bS2ApYTgSEp
    1equUh64t1sqq3qE9iTRLMeGQi24kefENCsnxea7uV97ccK7OaxPNn6QYm8Pj4pGnDrOIL
    chBAkGYp3X3FExYgNiwyzkvpLbz0059uMPKdGShOq8giBAjfLBxdLTBJ4XebXK1zTxm5P5
    wDQmnEbJPz4whLW2irTWZWXPFCjUC+5Ddl0PGYd727BITrO8HyzbbvftwHqq3SnzBT4EYf
    fOSKPsWimP8dONKDcmMYQzL57mPCJ2GdQM8xBThGGEvopdZXtpCUks+tTkMr0E34atzP4H
    WxClER8+bKjykLjjSovt6Ykf2VdewgO75gawTGSk5aq8NTQCZwwdjfaJo02PuZeaQaSMAD
    6cIwzQn+fmAtwhONwLI5bzVilxGYXbjGftHpKJg5kD3wSs+uDrl8d0eI0VwA
X-ME-Proxy: <xmx:e0k4azyUNzztzawulwx8XNux-OV26hP0AmvlDiAFScxDyvBkHL0NcA>
    <xmx:e0k4a4zoFbyTa90dOSCMBvYcRYTrAHqwQ8ksM737hECm8qT6wC2fnA>
    <xmx:e0k4a_--FyvZ86pe-ND--SYHG0B9Qzvvw8SIVtvTMniurY7HFg9ZjA>
    <xmx:e0k4ay-6QKsAnCjDvtZffCP9mXuCtcvSY5bM0Dtm6dhHq-2uLa34RQ>
    <xmx:fEk4a35Q6BN7r-Da4uIzBCjNV2lIgSaJtWyo0lpjOJzX5Y1Ossbw40iF>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 19:48:58 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net v2 0/2] ice: fix switchdev bridge port VLAN NULL deref and VF reset loss
Date: Fri,  1 Jan 2027 16:48:53 -0800
Message-ID: <20270102004855.64672-1-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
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

I hit two switchdev bridge port VLAN bugs on an E810-XXVDA2, both
going back to commit 2946204b3fa8 ("ice: implement bridge port vlan").

In patch 1, ops_unsupported never sets .clear_port_vlan, so calling
ice_eswitch_br_clear_pvid() on a VSI whose VLAN ops have been reset to
ops_unsupported jumps to NULL.

In patch 2, single-VF resets wipe the VSI's hardware port VLAN and
switch filters while port->pvid stays set, leaving the VF sending
untagged frames and causing later teardown to hit the NULL deref in
patch 1. Re-applying port->pvid in ice_eswitch_update_repr() after
ice_eswitch_cfg_vsi() keeps the PVID intact across resets.

Changes in v2:
- Patch 2/2 now restores port->pvid in ice_eswitch_update_repr() after
  ice_eswitch_cfg_vsi() instead of storing it in vf->port_vlan_info,
  addressing the Sashiko review comments (PVID filter being wiped by
  ice_eswitch_cfg_vsi(), IFLA_VF_VLAN / ndo_set_vf_vlan conflicts,
  missing del_vlan after reset, and vf->cfg_lock / VF readiness checks).
- Adjusted patch 1/2's commit message to match.

base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3

Ellie Ford (2):
  ice: set clear_port_vlan in ops_unsupported
  ice: restore switchdev bridge port VLAN across VF resets

 drivers/net/ethernet/intel/ice/ice_eswitch.c  |  42 +++++-
 drivers/net/ethernet/intel/ice/ice_eswitch.h  |   7 +
 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 124 ++++++++++++++++--
 .../net/ethernet/intel/ice/ice_eswitch_br.h   |   2 +
 drivers/net/ethernet/intel/ice/ice_sriov.c    |  10 +-
 drivers/net/ethernet/intel/ice/ice_vf_lib.h   |   6 +
 .../net/ethernet/intel/ice/ice_vsi_vlan_ops.c |   1 +
 7 files changed, 178 insertions(+), 14 deletions(-)

-- 
2.56.1

