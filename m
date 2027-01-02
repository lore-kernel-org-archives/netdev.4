Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798850951;
	b=tlFomMTf31zddzc0FNUcEe0qQMvNjjLDQywxbOjYUSlGczXyJuybKyyjkzot9xnNnLK8
	 pLgKOKxWbrni/22ECCX6omof4pH+4zG2sG4vvjch+SE83RDmQ5I4/l9MZ/IiD7gkeKQ26
	 YP5dNhKNrvqVO3l8SYJD/ZnKva++ajpNTTmyNui22lw0Z5AsT+eP7SImB6kby1QtZfqcL
	 yJLDhLb/KcVDgLhfWC/itqQpkiRsr/XzCGNSfpthr9jTyxEnb5QhZ5kIyeMytdK4yEl/X
	 CZLMbW3eqwAl55H20j+EpEkqSDpNJfbnRLQdy9wa6stwr2CJwIN2T5YUliFt8KkqgwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798850951;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=F/7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=;
	b=gozGuf+eIgBT49xfOZE18oYxPHpIgGVylWpgH5ae6W9QEGzF76hB/QlZFo+QRMQIdA5B
	 j9pIzjimQjle9kX4300gpYeFzYcQkDbKGx84FWLEjD8IvjGWS2XS+lCKW02/qyuqcVLuL
	 89pA08MJFz48TUaTc6hOlKP8lmYEBI1YEfW+qN57UVkSuWxG9DSmyc3U+Bqd8LyAEfssh
	 1DJIZj0toD472KMFot6YymNRE/rhIsbfMPyNL6AbcMxHU4XI2FnprRStirH8Ml4bpe8zF
	 OhZtZESDcJ0d4EST+APoDsWUno04+Ia4CMU3t+SK0YFE5AftPlKZhED67cpXc2S9zHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t4t.net;
	spf=pass smtp.mailfrom=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=XZrEFWai;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mF8pVPrm;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626A9606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 00:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t4t.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=XZrEFWai;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mF8pVPrm
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8960E1400116
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 19:49:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 01 Jan 2027 19:49:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798850950; x=
	1798937350; bh=F/7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=; b=X
	ZrEFWairGuhg4NIvOaUPr+seS2lKk689DRt8zK1en7qqQBgVTKP4GUPeEyIaUDCv
	PYloBW5aOfgxrGC9LRcc5vnfc69O5/EPlsktSu8LLyJ6cG96ixMURJkNS5ky8ZAh
	RGSthrSj9k4n07wt8xzIRIrMy6XYjvU//hRuk3HXPpemrYnKfpSQS+Ny4MUdIcw0
	QXJsLmxRejR7UkTBfON9efaJhdi4KyJHENQTwwZzUAN+nw/jSBUiUFqXttkLc13/
	BMeF+CKW0RotV75rN1Xhy/cxI3sKbgPkPgTgyB/NNU36FOMK4N7OqjWEqyTpsK2w
	5XZHgmNOW84VH0c1K6YhA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798850950; x=1798937350; bh=F
	/7R0zcMYET5z5QQwd0LAu3mOwqnvmA2piQWCE3ldH0=; b=mF8pVPrmjlGEV4KAh
	4W09cwHLQE1mLhdWJrxIVW2QXvv4pDKUixFmMQZrX14XtEvsNZV5svrt9992zkW/
	iZM1N7VCTP0ex+wUEpj5wCtYZeIXX1gcz+MScehFD/uguBYjq2E4nFrcfVMKkl8h
	vw+7k+56NM2zHc59ws6MgyhKrV/nA715lgLILZ4oqjwzLVI3wDN46UNWHGRGNIKv
	iIAqtq/KMsCk2rFAKvl5a3jGFoaGHM9CN1x09nPpGRJcXAC2eXQ6dEPqqExzxHI+
	J8kuTsdT1ShyZrBLWJyOR8/GAfulciPLP51cPZ8sysbO2k56vg64Brp/L7DRV8ah
	RE63Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798850950; d=t4t.net;
	mf=PGVsbGllQHQ0dC5uZXQ+; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:dkyOuLLmT/zfNFzsSerAmGrbxvJBA6TyfSRK+6BEegKm00Q
	CCUZwRRJXvFBek7T/FyrIMvGjOANjC4jfzMY0vQxseT9phEenRrjxt1o8zQuDyc/
	+aVchuRjfc+0efqdX1EwXrnwcSwB77lZ7wFM427URRNWW10V0X8wtUzCzkMuIQ7I
	flAJRzvCgpkibYIyCCWiTv6VoTwsdfEaZvbIy2yyxXfDgvz4Me508j0k6CR0ge1L
	ElDxj5/l5h4+0gF2IuR2a7iOAciYyHKnw774n81hp5mf8cBZA/CxbPIez1Y6diss
	Cc3Q3H1B+kEW/63HRvqRQvLrFve86I20wv1rhMA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QL/KTNk8qq+PYZayW/U0x5V0MdczHTwqm41N3We38+Q=:CaUui2rMoLW0lyZ+ru3hNsEFhq70FVg2ahQsGMWJDvE=;
X-ME-Sender: <xms:hkk4a0kQBOYQtiCYaJptRmULxjBZyzWLDOKOYqhTF-5m3bpjsaWu6g>
    <xme:hkk4a6UkFk1B24bbaKDX9c-zEjEGgOyT5xZu8uFehRZQMAQu8TjL2xFD1vZnleJPP
    aRzEw0vcWzMDhypXVPXi1HWNzTW_Z5V_1SJVNYjzjaHRm2vx8eDhNvi>
X-ME-Received: <xmr:hkk4awrjXy433C5NGpu7vJ8AF7TXinC9kPVCHLXbBKIvCXvkjsYNi1HWKbPeCU64XJJPb05mcfSW4xK3ufM6vxaTk8Y_CaQOwi132d43Vr_JDlou0g>
X-ME-Proxy-Cause: dmFkZTGtPFSMmrHQJGu9VFJmuw09/8y/rLsFwr8Nl6pb+V74r35Jd7QmUW/sEwnDZGmUTR
    3kR4/b8Miz7Je0v/IUXnGAT3JWNb4iV0Kb22cPGYM1rPmI/5cREY1vfNha4Nn/CnXNxFxc
    D+GUZyO9nNTMlYwU/TwaNvBcQ0fPZ67iT6B0mw157vFAo7JOmx0KDPB1/BXlQPGBPNDKLM
    XN3z9ZIvA9VdFlMtS/AZSUEiM+ki+x6f9qbcW22ZLh4JaWqRCs14wE+35h/8j0EMnzMQ/i
    l51F0VdArtTXgK1cZWkSaDe3OIGujP65SdI1cSvDg663RQW2z/xJMhZyGr1t0q7LY3ZlP0
    H1V9sg5t3tmmhpQOu0xOUHfgqNe4pvOXrppp3+7qxlrictAud1Ay5a/u4naH4Yv2Rg3T/J
    TfhUzdtT917tATuOuY5kFR1nIAYvUB+UWzIrSyTcjvXsfAmcJZes22WLFxuEAM6sMRp2DD
    HN77ryRycYC/9DAQal88glXd7br2uNeEzusjiVpLhUBK6f5tNSMzJ8btitYASZgIKe/f7l
    aGTHoK8zcseOvOv1ZcY7zLxb9YsdI5PNwSRfHXEyEziOMGQvaGCRMBQyntROS6Kwth0w/v
    3hMTOKYFhT5P2wNv2USkUk0p70EKaD8duqzSKsSIozyiyAEyjXVUQaMdGrNA
X-ME-Proxy: <xmx:hkk4azXzsOu798_PW-Koeolg8IJzHJS0ZrPWEJe9t9Tw9r7EUF1plw>
    <xmx:hkk4a5EOo_nY_jWXqKr5dQLLPMp2PEF6hOVjF_O6x3mNIr9gsbS4qg>
    <xmx:hkk4ayBt9ZKRAMH_cvA0_dzCft7oG5Y9Sn7EbCCIVAT408FlTmmcOA>
    <xmx:hkk4azyEgTNIB0QAwccPLSnovrkcFf-Ol5mGkxGDvINDlTiM4t43uA>
    <xmx:hkk4a1dPKeNc-JnEqgYIijy1OaKFzT6PWMt60x3LmN14Lfj100NoUWih>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 19:49:08 -0500 (EST)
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
Subject: [PATCH iwl-net v2 1/2] ice: set clear_port_vlan in ops_unsupported
Date: Fri,  1 Jan 2027 16:48:54 -0800
Message-ID: <20270102004855.64672-2-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102004855.64672-1-ellie@t4t.net>
References: <20270102004855.64672-1-ellie@t4t.net>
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

In switchdev mode, if a VF with an offloaded bridge PVID resets,
ice_vf_vsi_init_vlan_ops() resets the VSI's vlan_ops to ops_unsupported
and calls ice_port_vlan_off(), leaving clear_port_vlan NULL. A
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

