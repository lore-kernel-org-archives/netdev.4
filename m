Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330937;
	b=HKIwhlYpccWhL9DPcviGnb0NrrjrV+QVHO/eiSaowDdPzb9ChFP1e9IuPxjh73B4j7kA
	 bWPeNqukPQJ8ngHq+wf/6d08CFZ1qUNEc5TpHUstJ5goYmaVZqWNPXL5oRx3/wwOdWzwB
	 dpfeIhPY/0ZTs00muK5yHbb7stuteP018pzNOX6g60k2Hee2jpJP+c/cpeaQ7jzb//lRV
	 wLsJhXgI96Kahuot3MwpOtdpWI5eaTuEWnGcFobbnsdkTcnSS640DcP4SQZXeRrr6A236
	 VOoxoG41Y9Uss/7SJTC4II80TmarpCBmLD4ZIX2JDT6RQoRl+kuWCWmVj/bVyKuUfhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y3m55OrT0Ko7TuanKzE1WalXrnP2sqN7yiR79iFMKOM=;
	b=4ey9XnMl0dFxFAw8WFhLGG9DcWi+kZSG29f0p0pSDeRzNCHt61mrPw9zKtYHTQcChqzr
	 YCkP5deAR1n9D6ik2UHgzWjfocaPyu1o1RtUw8FxGw9dDscKylMF7Enz7w4YaYiEIbdbH
	 T+/LfbUKLwxPKaRqi3Wt80g3k2pXRmbtjuS1T3lZkUNuOX9AKX3ChaUKyFZ5OSQZlOR3A
	 apIGtxCvZ3I5AjC0mQPt9w9LgbSmxeJtBJ1Ml6ekdZgxKhelUWBhHO+S7l6XX2SR6CcnQ
	 ZxyYGtcLtFJ8qk9r6HofDZ1kVeRNclZAj0yy064bgkjxRRX7k4fMgIdflH+XopcI+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RtZVg2hq;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69698606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 20:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69698606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RtZVg2hq
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-91c1f548f87so3302176d6.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 12:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796330936; x=1796935736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y3m55OrT0Ko7TuanKzE1WalXrnP2sqN7yiR79iFMKOM=;
        b=RtZVg2hqADk4MaE/mr7KGEfHQ0dQHcs8GqYvDg2uo/aIr5h9E+1IDu3doEwAJOVatv
         Ofj7Xvsa7gDYw8BNG79Qe73ksPvpVt8jzgcsEqpeM5w5c4fVqD1OWw5WskyPidJkY52S
         D4/PKlL7nUqh4mk5LAtbqjPzuqao5ez402ZaSezOyeEdn4DgumqWHE9uFNN9/ruAbeK2
         rCsMaY1pKSmOjzUrVu/C27IRpM1mQT4+YCFpYlEy3SYj4LiSOujIE3tD/tuGqwqfP9I3
         /ux58pRhMlv8Ie16knIA5PlswTkVhXy6eEWk4EQC0dCbJeWulAOnMULTflP7mEZOrlPy
         Ib7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796330936; x=1796935736;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y3m55OrT0Ko7TuanKzE1WalXrnP2sqN7yiR79iFMKOM=;
        b=K5VGTgca+fLk2i+sI4KE4BuhbqaRcix4aCff3mlC4jvDUF8TD18zg+Mo/FtLvaAqca
         yjHgOPv0kbRwr+DjQYq7TteL+LoIEVidm29xjezHZpRE+E+Q0N6z2JU7SdlNpnrndJze
         Fqyd1GbsJAAkrMD9hc8/oUJrsf+hx4ycS6S1aplv4rjDzlbU1ZvRFM407dT2ZWn13JW3
         e5v2wnA6LCOfPKY+UTVhLZZw9Vp3reV1VOEORPF+6ecJDTVcIWbBIs0vGzxy3VJ/8TND
         AeBjK+p8bAquadhbmwdgBWHMj4ZyvEDqfSHPmtrm/q9YP+2gti27ez+hC3yk9bQI+BT+
         OvDw==
X-Forwarded-Encrypted: i=1; AL+hErE9CZpDrscD2HtNGXL+CganqSIYyMVmUOCOTLD+MWJDG2ouuUMoMQh1HflLgRqvp60Dwe6om7I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GiVQLdJSmOwA4tbmeZahjTt2EYB0Ks7txiBLbt8BEO29sUG6r
	7WYv0UZOAqPix9HMaJ5FfXqNMCQYLr56+5KyyhHxftJfD4sNab9+ERbm+rtCdXo7Ktk=
X-Gm-Gg: AZFdTZeUcV7t0jDcc+mCZ0PWlygOumx6N0HlUHZ/HgvWBd74i7IGhH89FOqHGBeBLzc
	fioGbEBNtfLDEUMdxhyGlBcfa4Iaixo5QwzZWnWn+Ty5bOvmxT5snKeJ+7XnkaWoHwne0MC2Eyy
	e92AAtM+4xns54439BGLAdC0HvdY1NQ1/Iqv6QHbwKyn5ozaAzeFOEt0Bgv9Fp1O+QT6dmXibTJ
	5ACNkf/7HrTiAr3jnHj6JIMbj613uNPa3X7kZVUXhYbLtan8M8Srkorjq3ZENicbbVjAsUixzJG
	Bpd/iUxB7DXOp70yc6/mnmO/dmLPSgjgEVJj+JQFPFb+lhi3VB9RNmhnh8M/JHoTn9wfuOVbIAH
	jDRZ9wdp8kbspX0YWErp+nFlj0Ci1XnWe+8CkYzTJSjEZ0sMv2SY+OEXPj3ew1xlWdj3w8PO01R
	180ipqrnv8ml2a5ZNMifyZ0lNuGxKb0B/7uzwgftjEQCT82b4Ndzk2zasr/XQ9KIs2SRZ9WUf9y
	2nVocufimIzglZmmw+vQvDRtFwlUtLlB1SKPkq2b/Ztv8vl3eTId73o8LiN4XRIeb7y0KBva302
	6DctmOIz2y1+4HmbA0549j+lwf5dwDa9OkqT+dZ5upFBkE8YxG7+2UkGAoQvYWjSbIoHqJdFK1l
	BaQ==
X-Received: by 2002:a05:6214:1bc7:b0:921:d7c3:7b57 with SMTP id 6a1803df08f44-921d7c37d0amr47014906d6.40.1796330936187;
        Thu, 03 Dec 2026 12:48:56 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c810:be07:df67:ac94])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05801f1sm3778466d6.23.2026.12.03.12.48.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 12:48:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Felix Maurer <fmaurer@redhat.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Shaurya Rane <ssrane_b23@ee.vjti.ac.in>,
	Xin Xie <xiexinet@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2] net: hsr: don't take the PRP RCT from host or interlink payloads
Date: Thu,  3 Dec 2026 15:48:54 -0500
Message-ID: <20261203204854.21502-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

prp_fill_frame_info() looks for an RCT at the end of every received
frame, including frames from the PRP master and the RedBox interlink.
If a payload ended in bytes that look like one, the master frame went
out 6 bytes shorter, with its payload changed and a sequence number
taken from it, and the interlink frame did not appear on slave egress
within a 15-second capture.

Skip RCT recognition on master and interlink ingress. Frames from
either port that already end in a valid RCT are now handled as
untagged frames, so that RCT is no longer reused.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: 451d8123f897 ("net: prp: add packet handling support")
Fixes: 841afc9143ee ("net: hsr: add PRP interlink (RedBox) datapath and duplicate discard")
Suggested-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Also skip the check on the interlink port, as Daniel Machon
suggested. hsr_get_node() has the same test but only uses san for
LAN A and LAN B, so it is unchanged.
v1: https://lore.kernel.org/netdev/20261202165002.49988-1-bugs@stellman-greene.com/

Tested on net 90ae4042bd9f (7.4.0-rc4), arm64 QEMU/HVF, generic KASAN:
both cases failed on base and passed with this fix.
A reproducer is available on request.
---
 net/hsr/hsr_forward.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/hsr/hsr_forward.c b/net/hsr/hsr_forward.c
index 44f6d9c83180..86d72325afe3 100644
--- a/net/hsr/hsr_forward.c
+++ b/net/hsr/hsr_forward.c
@@ -682,7 +682,8 @@ int prp_fill_frame_info(__be16 proto, struct sk_buff *skb,
 	/* Supervision frame */
 	struct prp_rct *rct = skb_get_PRP_rct(skb);
 
-	if (rct &&
+	if (rct && frame->port_rcv->type != HSR_PT_MASTER &&
+	    frame->port_rcv->type != HSR_PT_INTERLINK &&
 	    prp_check_lsdu_size(skb, rct, frame->is_supervision)) {
 		frame->skb_hsr = NULL;
 		frame->skb_std = NULL;
-- 
2.53.0

