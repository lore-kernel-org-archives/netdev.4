Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787530;
	b=4UzJuLY/7woQFmWFtYAhWmYpQUMs+IkW89FhSWWkDV4LGBaBtLKU7IwHSVkb7AQKx1a3
	 sqJHWtrLzn8A448JHHBu6uKvcQAyWx/wCtkfW/H1yEOyLx1HD1yeQQyQfSwcrAgiBzQSa
	 IWISwvOLUqUX1NrUoDmYa9+Va2+CWVKNKKOsP+kn+o+8o+7XfUubDI9uFuoBA/d11peoU
	 Nm1bRBFqQmc4XfnSutMjAOT1Mk65l4suRcPgirBV5wzrAEM86/4h0SQ73EL1JlaAHDAXn
	 Ge1KL/LFgk87Y30wq9ZAzbyvyuBxSB/JIPZ2IG/C2orcZCQOY3/C2BftSLMdO2FcfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787530;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dljGjqTGYfaxh1xdfHjccqWhOU/RmP8z46m+BLZkP5w=;
	b=lFCW/YshvcqFxWzIsx7HaZ1Ga0m3mJ+X6CCxmlVZniu1q3TKltw0JVJ671MJSieSxxxj
	 aVw5knGWKbmU6qME6ZYsQ2wAeUjvklhRHYJEU2OnlZmWgL8OAdqB1rvk7wPInehT9/HV3
	 dU2mSlhKyRVXpkxM+i6NLjgV1Uxi+kyuZd92aFG+XyiZXiUMUcQqFhG+ZD/VW98VTnvSo
	 9bheQAx5mE6hJvWTdpDKc0a5lp4tT273Stw1yq2PNGJTjlpr+09ZLtRmVMyGQ1/r9EI+s
	 7LGCySPQ3+Q/14X6ci5V3MojUsNN8L/Y8ldIWA77bOv8eQ/XKy8GNILlxYNn5QYfgfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=SQwa0x1d;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C46B606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 03:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C46B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=SQwa0x1d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=SQwa0x1dXzVNlpnzN1ZgAWjG+dZo5YESWzIlvFB9xmLALa5Hares0rrgVoNayOWig4ewtRB85JzAu
	 fvghlYEupKhR89EPk0IkJHWHbkZM6Sm78n/LwV3lL4XYBQBAtaW+4e8I7Qipgw6uplQzMofSJcMq4Q
	 88qnpUgFR2l7aIsI=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b18cd3f06a-d2767;
	Wed, 09 Dec 2026 11:38:40 +0800 (CST)
X-RM-TRANSID:2ee96b18cd3f06a-d2767
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from debian.localdomain (unknown[223.104.148.195])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b18cd3e37a-46602;
	Wed, 09 Dec 2026 11:38:40 +0800 (CST)
X-RM-TRANSID:2ee66b18cd3e37a-46602
From: caoping@cmss.chinamobile.com
To: fmaurer@redhat.com,
	kuba@kernel.org
Cc: pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	caoping <caoping@cmss.chinamobile.com>
Subject: [PATCH net] selftests: hsr: allow expected duplicates in the clean link tests
Date: Tue,  8 Dec 2026 19:38:38 -0800
Message-ID: <20261209033838.3628193-1-caoping@cmss.chinamobile.com>
X-Mailer: git-send-email 2.47.3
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

From: caoping <caoping@cmss.chinamobile.com>

test_clean() and test_cut_link() run a 400 packet ping at a 10ms
interval, so the measurement spans four seconds.

The duplicate detection records seen sequence numbers in blocks selected
by seq_nr >> HSR_SEQ_BLOCK_SHIFT (hsr_framereg.h). A block is stamped
when it is created and is not refreshed while the block stays in use, so
a block whose sequence range is not touched for HSR_ENTRY_FORGET_TIME
(400ms, hsr_main.h) is dropped on the next lookup and its whole range
counts as unseen again. Increasing sequence numbers keep creating new
blocks, so over a four second run a frame that is retransmitted by HSR on
the second path can land in a range whose block was already recycled and
be delivered twice.

The duplicate discard algorithm of IEC 62439-3 is allowed to accept an
occasional duplicate, so this is expected behaviour and says nothing
about link health.

Both tests pass accepted_dups=0, so a single such frame makes them fail.
The shorter pings in hsr_ping.sh and prp_ping.sh cover one second, never
cross an expiry boundary, and do not fail.

On the netdev CI the failure rate was 7 of 192 runs, all of them in these
two tests: six on test_clean() (HSRv0 twice, HSRv1, PRP) and one on
test_cut_link() with PRP. Running the test locally on a 7.4.0-rc5 based
kernel failed 2 of 13 times, with one and two duplicate frames. The
packet loss tests use accepted_dups=40 and never failed in the same 192
runs.

Use the same 40 frame margin as the packet loss tests. This was checked
to still catch real faults: with both slave links of the source node
forced down before the run, test_cut_link() fails with
"Unexpected packet loss (100%)".

Signed-off-by: Caoping <caoping@cmss.chinamobile.com>
---
 tools/testing/selftests/net/hsr/link_faults.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/hsr/link_faults.sh b/tools/testing/selftests/net/hsr/link_faults.sh
index be526281571c..90af82040314 100755
--- a/tools/testing/selftests/net/hsr/link_faults.sh
+++ b/tools/testing/selftests/net/hsr/link_faults.sh
@@ -214,7 +214,12 @@ test_clean()
 		return
 	fi
 
-	check_ping "$node1" "100.64.0.2" 0
+	# check_ping() sends 400 frames at a 10ms interval. Sequence numbers
+	# advance fast enough to recycle detection blocks, and a frame that
+	# arrives after its block expired can be delivered twice. That is
+	# expected for HSR and PRP, so allow the same margin as the packet
+	# loss tests.
+	check_ping "$node1" "100.64.0.2" 40
 
 	log_test "${tname}"
 }
@@ -254,7 +259,7 @@ test_cut_link()
 		log_info "Cutting link"
 		ip -net "$node1" link set vethB down
 	) &
-	check_ping "$node1" "100.64.0.2" 0
+	check_ping "$node1" "100.64.0.2" 40
 
 	wait
 	log_test "${tname}"

base-commit: 229a3df3965f65d673a40b89433518812091eee5
-- 
2.47.3



