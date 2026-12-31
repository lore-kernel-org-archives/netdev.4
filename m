Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751413;
	b=qawb7JuN05YaVFaNb17X3iIs2ZQEUBib86wLaczyyqD8k0tsV3TnhEZwveiEUMLfSokS
	 jw3c6vcfzidb2XqIAAexa9moScv8ubiD2CBaFA8HfV5uiPRDHbMxKSwi5rURhdbFrSdyH
	 VW87zx0OfUYC0jOVd0ApSMgLt6iUHY2ZfhXGDljADO5LjJYzJPxjwx66ZfuiJ8TD8TH+Q
	 LhTCNX/v8BcvcnrjQsO2gMDV19EwXBRs9lGLvsiTtd8yTdW2ZfvVLr5O30FwwtwYGXcVN
	 mPHQFkoba5dTe/QOFgt2FnscCOLj9HIr0wJu4l654a9Xr/ngeFyUutt/VCd9Kbhympg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751413;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=LO9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=;
	b=enxWqBYKIDnIXRtd5Kms9rbiAknudyA/XtyKoKMaCCbtBOXrs1DqQl9pTbRqICP2YfeZ
	 dSIa6GP/GpB3syxd+pMu9W37E+bqOqPV1g61E6HzVaICa/lEzP+OFy15pf2UjpEaMAkWP
	 w7dd6Bl8ZhVGkeiDbrRYzRWGBxEKBcL1NmpbAeLHgQkKQz9HP7cXatE0cQYfCZ6Qa8it0
	 qSd0NgC3W8lbwdS8mugvnELiIQY+jn7YVBkFdGkWSPqVynhpUiDX89a//353VvSbWMeUz
	 hQ3FZyavxuDQpCC1WLpTAdTBwfA/pifATHYWtoTpZ6/8SCTlhDBr/4LQB3gPpjo07zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=t4t.net;
	spf=pass smtp.mailfrom=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=2pGYCUzO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a86gWLf7;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04642606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04642606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t4t.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=2pGYCUzO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a86gWLf7
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 370B7EC022B
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:10:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 31 Dec 2026 16:10:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798751412; x=
	1798837812; bh=LO9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=; b=2
	pGYCUzOAWuVy2nJRvnGvVJdLl19CmDKhius1OQSD1OtXb6VYQIdNeg8sCUYz2EV2
	lSYcoRO/zX7+Ahtlu3C1+d6Y+9k91DzvHcy1UXoH73gR9pDXGvukswmwJKMwLETT
	ZjxxyqlqVGwEKIz7prA91qyWWgx34cXuJhuNRXcT07lNi8DnOUgvV4jQBVVDadU7
	0zajSEDrQihz7sVHmbGPHh9iHYdUUDpfOkDikKAmP/yIblLU0XvsazQaqaH8mU+r
	Fq2SLZ/3B0/i0J5SeiiP6VjGOETHNNMOSUcF3ymHycVK4b9zm8QC59FV20N/iSi6
	GEPJF2EPfbIAvMwvHAGbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798751412; x=1798837812; bh=L
	O9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=; b=a86gWLf7Dtl3icxG/
	guYg0wIck6Ji9H83xBtN9/vGmhkoHhy9vUZitDRLDVTfe+mpV4NPw55lbE/2o04H
	F0zJLTKLXUz+swBRd69Aw64qYOOLyuF4vGnijD6T6WG50LZgm64/Klf3ZzUSc/rZ
	GdldWw7XeYJrMBi4XgSMOJ1s1wg+UT2u79wyX6FhExHaOHNQOVHDIpzWIUv7wAk2
	GkuUn9AxzDwvG84RGYgIR9QQ5MLWgemrq+Ja5e3DNxPlVWiuWE2lY4gJLBliPL3q
	pxApDiNiCtDsjxZVluyyZhGFVz0vf4iow08nrqstCtjUzQYycmoo0SJjmBRTicQm
	lQUGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798751412; d=t4t.net;
	mf=PGVsbGllQHQ0dC5uZXQ+; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nRBMEHtlW7LLGzCCP66IMsO/hcsDZ8NBo4sq0D/4nZJrh+R
	YPpe7lvhD4IhPGDf0dEwXLnGcBupawjaz++j4TtWG42NQG7IQze/qHUZcf+XJW8y
	TOHA4z4ibn9o0iMpNgITY46ebXeewn4khUP/Bvqv1nItOy6CZDJb6O0z9j+xi47v
	rzjoIfSNeD7TP9dbUWyFrRgSNm5ExTK2xIXgoAyaWdu1Ds5yssyc9FTUhGLsVVzD
	5+ru5I+siXzvS5gBecnnSNwRo1y0uYurs1wKULh8/cB2dryiUo8P5IxG35VPbbT8
	kUrOtrp8hVnLmNkizpg2eBolrdU2p6CSrBbfR4Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zfV6T2l/UZv4DRFvVvde6RbdjXCGlXuwoFIILrUp4QA=:hzAC/d/NzS3IL6kTM5fykuieU7BKkteO59rq4Wl6RtY=;
X-ME-Sender: <xms:tMQ2a_3NJT6R3lf_v4PUTtuIB1_As2a8M9DOrMjJ7dr7AJHBGG5C0w>
    <xme:tMQ2a0mi0x0Lh2df7uNzq6ibbNZtWPVVPv9dHA4REvFuFJT_AtRvhjKms42zzOGgi
    03H24x_-U8_c5vygFRzUQffwiPLHlSaLu1wnU7OqlfZXedZDglDbWSW>
X-ME-Received: <xmr:tMQ2a965H1nvRlqAlJtkLvUPOD1IQ7XZp0wJymYrUY-EV9hvLBxdt8qstgsJzGmH1vzPE0_SyETspmOZuE_bEvsi8zxE-ze_tbhD-NhYlRsEV0Vn8Q>
X-ME-Proxy-Cause: dmFkZTGtoovGSuI5n7p9TbfRyo3u7viQM6h/uOT9Q8ygAzM5PZVDTUOIwDtmINd9v590u5
    A/qaQPWatvCWMhfsr9DTq/2eWa61cpSku2O7rSQoUiCDFeNQyH3GWENHq2ORV6Yyvzt1w8
    Urpqj8nFK8UTV9BRSzKk6mSgO07wT6TFCenvhZUUtvvuyOxodktuh32Pe+vas6vsB08cCE
    kOrd+Cm9nb7ghFsDGqWnlYNicWFzC9rEvb1ty+g3FHjE/HvESQo47E2bzmImOuqeS/SMSa
    SZzKn9rvwACuIjrGe85ey+SRvdu7hdJpAzTsgMi4jlMFSs5wxCsSHVTZYq01wJQ90hOzAU
    YJEWSEqtZrzEvKcWsqodIx95Zgfd79IIXiQ7ar6gBymL5KAZrB/2FkloEMahiJgAl0Ki8y
    pABjKLfFHJ2y3dAO6yForaTc5PDNoiDcC/2Q/pjFuQCZM0J4eIr8j5B1w4PYE+/RP3o0bZ
    sG0XyrDnLc/OfpxiwaxfABTeAGPA3zJP75wDjjWagvOeICAZadZY3O5xrg1tqCMGontBoe
    4YKQMxaw2t4JtyJs3STTEJ7kkTMxCXGUYaPUduYATZ3ZkSqQHaaCMMVQV/kE0FRuMcmAd6
    HNwC2CIbEfK8dsJGhGzZCznlfEdQXga4tsLDL/QjIH4cUsuM80kydrZg7GJQ
X-ME-Proxy: <xmx:tMQ2a3nj0V00tDZJ4VQ857UAkQ-4ubTd0JRKYZy45jz-xkXW-oe0hg>
    <xmx:tMQ2a4VzNqBgWCpPUMBGm774bJH0621CuMUNkcTEajkIa6OxdyOwSQ>
    <xmx:tMQ2awShWpXE5wTrPsYL9AOkUfOBfNQKD2fJ8RlP6W6RwuS9yIikhw>
    <xmx:tMQ2a1B0Z7ORv435-7yhiFjEV1sDCFAScxfBftYgwbpFYgCnzd5jGA>
    <xmx:tMQ2a9qBrbDPXhWEHY_8Orf-vyv0qcDPMyN10kiLYLzCqtFPsAvC0fPN>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:10:10 -0500 (EST)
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
Subject: [PATCH iwl-net 1/2] ice: set clear_port_vlan in ops_unsupported
Date: Thu, 31 Dec 2026 13:09:27 -0800
Message-ID: <20261231210928.37289-2-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231210928.37289-1-ellie@t4t.net>
References: <20261231210928.37289-1-ellie@t4t.net>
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

Commit 2946204b3fa8 ("ice: implement bridge port vlan") added
clear_port_vlan to struct ice_vsi_vlan_ops, but omitted it from
ops_unsupported. As documented directly above ops_unsupported, every
entry in struct ice_vsi_vlan_ops must have an unsupported fallback so
callers receive -EOPNOTSUPP instead of dereferencing a NULL pointer.

In switchdev mode, if a VF with an offloaded bridge PVID resets while
vf->port_vlan_info is not set, ice_vf_vsi_init_vlan_ops() resets the
VSI's vlan_ops to ops_unsupported and leaves clear_port_vlan NULL. A
subsequent bridge VLAN removal or port teardown then calls
vlan_ops->clear_port_vlan(port->vsi) in ice_eswitch_br_clear_pvid() and
triggers a kernel NULL pointer dereference (RIP: 0x0).

Initialize ops_unsupported.clear_port_vlan to op_unsupported.

Fixes: 2946204b3fa8 ("ice: implement bridge port vlan")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
 drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c b/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
index 8c7a9b4..9e8c04a 100644
--- a/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
+++ b/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
@@ -41,6 +41,7 @@ static struct ice_vsi_vlan_ops ops_unsupported = {
 	.ena_tx_filtering = op_unsupported,
 	.dis_tx_filtering = op_unsupported,
 	.set_port_vlan = op_unsupported_vlan_arg,
+	.clear_port_vlan = op_unsupported,
 };
 
 /**
-- 
2.56.1

