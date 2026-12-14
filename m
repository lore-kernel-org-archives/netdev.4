Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260023;
	b=utNwjKxqGx6czpSj57VP9AWxOx9Ly/0OGAF5m8NG/4/W/0zc6ko64sGdjJNWUNpmxqXO
	 WFtrV/LpNRWYbUO2MJ+Xu5plwMYjKJWgqpbWOFc4RvHl3rK3bTFHaijh/LKMazb/EbNDR
	 n06pUz7TG9OWeitfSkHN4SGvzmHx2jj3cuUjg+ytQ6MxuiiXWlIfH5ErBTHv0wy6r10Em
	 4T67VxWfY8RUh1DW6d/bCmnx7TqQ7TgPZlV/Q9Btl7rY+0F9Tgf7ozWOoKkmAUPVKJKFp
	 XLjcRiVFQW1ukM6/snJccIT4gnkR36ViKeyF12Sg0qsgTlOhEO1hG64oMkbfkadRYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260023;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=Vj7dLcG1A3g1hH7M9qa/3lKpsFsRY66EZxKoL/iURBQ=;
	b=hlrHmBc+ls8erG7D5erHaIyqmRYFwysn/myeFAJop9VmrsnUxYXSonavulEk3Uah1Fbw
	 F79whUGNWEfp0WT16q0y0f/vZA6V0JvJqJ5fK6XojOVAu7hXlJ+kMW63rdaRAlsdeUgad
	 /buDnIk8x5pmP9AzPuf5W5Oa7okOzqWy2r4v6y/c2r35i/2QwkabrtZ5ps7YxKdVCZq8U
	 vBsAW4b7fBazw/1y+RWRuvDSAhAGk+JqYSQ9BOvUi4PxaGmRa+3TdWyJQFxZFhocerEYm
	 slrZ3qm2Xq9qbUb53kOWx9Rv0SZcgasuZpKNnObmGOYLPYfWtZJFiMlmWQRTVNqrAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=abbP767y;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7A6606A680
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7A6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=abbP767y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797260022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Vj7dLcG1A3g1hH7M9qa/3lKpsFsRY66EZxKoL/iURBQ=;
	b=abbP767yg+Z37SDz4+e8TQbhXNJTQPLG2TS1swWaWPF99huLTadcoJT4cgA7Z1h0gqnXRV
	bIvAUVfLFg5zZ5cMfc8zdsUpUblBNdjsjqvaDPrqwS9G2/JZrWbD6kqB+7QdXkcRfTem6A
	Zv4QarW/xlo0mfirP7VsZRhiTsWAgCg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-224-_LAF5_wCNF2af-iWMOeyQA-1; Mon,
 14 Dec 2026 14:53:36 +0000
X-MC-Unique: _LAF5_wCNF2af-iWMOeyQA-1
X-Mimecast-MFC-AGG-ID: _LAF5_wCNF2af-iWMOeyQA_1797260013
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B85EB19560B3;
	Mon, 14 Dec 2026 14:53:32 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EA788180047A;
	Mon, 14 Dec 2026 14:53:26 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>,
	stable@vger.kernel.org,
	Junfeng Guo <junfeng.guo@intel.com>,
	Simon Horman <horms@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dave Ertman <david.m.ertman@intel.com>,
	Mateusz Palczewski <mateusz.palczewski@intel.com>,
	Leon Romanovsky <leon@kernel.org>,
	Rafal Rogalski <rafalx.rogalski@intel.com>,
	Shiraz Saleem <shiraz.saleem@intel.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	intel-wired-lan@lists.osuosl.org
Subject: [PATCH net] ice: fix HSYMM register out-of-bounds in symmetric RSS XOR
Date: Mon, 14 Dec 2026 15:53:22 +0100
Message-ID: <20261214145324.2823469-1-poros@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

ice_rss_config_xor() computes fv_last_word - (src + i) and passes the
result to ice_rss_config_xor_word() as a u8.  When src + i or dst + i
exceeds fv_last_word (23) the subtraction wraps to a large u8.
ice_rss_config_xor_word() derives reg_idx = word / 4 from it, so the
wrapped value sends the HSYMM read-modify-write to a register outside
the profile's six-register block.

ice_rss_cfg_raw_symm() finds a protocol pair at field vector indices
(i, i + len) and checks only that the pair starts inside the parser
profile (i + len < fv_num, fv_num is at most 24), passing the full
protocol field size as len.  A raw RSS pattern from a VF controls
which words of the parsed profile carry the pair, so a guest can
place it right at the end of the vector and drive the wrap.  On E810
with the COMMS DDP package, a pattern that puts the inner IPv4
address pair of an IPIP frame at indices 21 and 23 makes the PF
program SYMM ENA with FV_SYMM_INDX 31, past the 24-word field
vector, into GLQF_HSYMM(prof, 0) and send the mirrored write to
register index 63, an address outside the register block.  The
corrupted configuration is global to the port and survives a PF
reset, only a global reset clears it.

Skip a field pair whose words do not fit the field vector, and bound
the register index in ice_rss_config_xor_word() as defense in depth.

Found by an AI-assisted review of the ice symmetric RSS path, verified on
E810 hardware through the complete VF virtchnl chain.

Fixes: 12ed3e5a03a8 ("ice: add flow parsing for GTP and new protocol field support")
Signed-off-by: Petr Oros <poros@redhat.com>
---
 drivers/net/ethernet/intel/ice/ice_flow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 38ec66f09c35bb..8788cf258f68e5 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -2292,6 +2292,8 @@ ice_rss_config_xor_word(struct ice_hw *hw, u8 prof_id, u8 src, u8 dst)
 	u8 reg_idx;
 
 	reg_idx = src / GLQF_HSYMM_REG_SIZE;
+	if (reg_idx >= GLQF_HSYMM_REG_PER_PROF)
+		return;
 	bits_shift = ((src % GLQF_HSYMM_REG_SIZE) << 3);
 	val = dst | GLQF_HSYMM_ENABLE_BIT;
 
@@ -2315,6 +2317,9 @@ ice_rss_config_xor(struct ice_hw *hw, u8 prof_id, u8 src, u8 dst, u8 len)
 		ICE_FLOW_SW_FIELD_VECTOR_MAX / ICE_FLOW_FV_EXTRACT_SZ - 1;
 	int i;
 
+	if (src + len > fv_last_word + 1 || dst + len > fv_last_word + 1)
+		return;
+
 	for (i = 0; i < len; i++) {
 		ice_rss_config_xor_word(hw, prof_id,
 					/* Yes, field vector in GLQF_HSYMM and
-- 
2.56.1

