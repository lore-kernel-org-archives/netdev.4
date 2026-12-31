Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704635;
	b=CJC4cvq7MGstbq0ut/k8iYBfmjt4PsfIwgM7ee4+qAwGWNNQw4MMVTk6SZtLBixyM1qo
	 /m5xp+FXzjbvahxpLh7WgRPQCjgDB97CPTX24RtR0Ribz+Xs8+7za4/ewkPaYGMLBDvkG
	 CVOZ+0kbXL7kmPZLxIm6vorr+xIjEhhAz/g7xaMbDHsySQBeLki+3K33YjHUo25IRvmLR
	 DOiMi+jUdX+CnoHpmCt7iuBMRRv3+3YaMsMGruycuSrhK0MbBajTKRAOOEykywm1yzgez
	 9DwUmsS0Fro6U5DEENrTUTiavUz1u/FzqabJUdUGQL3kGvEnMWVgDH2bQ6w+DA2iz/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZqvQpLpbRILGhvs3IB65sFHsBfi/xRqnj/NwsadsEQ=;
	b=qSS9+xLgsB+FQ8PCIBAakf1ETVBI6ANn6hufeVMAQMBzZf8KACmBTgs987BEfh2R9h+S
	 scQd4mlSKGCNhGU9/xwomnHrOD5A9jtTURwzAepBhhUPXiGKNCPP+GzZ6WbDvJfkTaW3g
	 TXAtiUWZW/45bUiwm9ApfkP9u7WBJFS9spzEu3VfyYcwXQRxmySOO4B3emppUnVYZuguh
	 8wHuyOOzrOinyZPDM7+yBmc3CtrCr8vYJgHxVaw8T/HHFTog18wjbcnIyoFSjSfSbxJik
	 SNRDHfrK2Yat4N8la91xMtcP4YC7AFJC03ibkNaROVCmTuw6PTX/I2Chfc3rRIMkFng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrAMzc5v;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233E9606A683
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrAMzc5v
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so9478806c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798704634; x=1799309434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZqvQpLpbRILGhvs3IB65sFHsBfi/xRqnj/NwsadsEQ=;
        b=jrAMzc5vcatxMZxegLEUsz+4MNlbcEgltib2zdTZvDadx0g5yCnFbc+PTVfZgSzsJG
         9My04zHojpzxDqQOHeLhBGLxbfhNs9y8mLtLEPqlA59PYJohc7jSmfihfoBsKK2sP0Q4
         Wk3zcU5FK92cqBbTiEmTBjmff7rkdjv1CHe03HKV0rwocQENLGNBZLWtMYLU+fPlLcoa
         QmwNSSqy2MnxISnYwoRahhsVBy7+RGMS5swOknXhRzccM5ktAQcGwmtvvs5C9f/XH6MQ
         ALDQB1utcaknZAI7EK0jiAntwJKoSebldWSUuRMpPBB3TDkG0la/yTyXPzfdYt+1vLXn
         bEwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704634; x=1799309434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZqvQpLpbRILGhvs3IB65sFHsBfi/xRqnj/NwsadsEQ=;
        b=v+54YAe7dk2aNWYqnS5sgGDWpIuIm41lQGg6Cu0FIHEMITxdzYQfcORi/HBHZ+bqbB
         T/XkedNymS851RU6G6hK/AYp5I2TO2Svw6x61u4XzYxGodRlfVvWA5wk4XpdKotnBFUZ
         aK1PzhGClIOEx9yVT2HJV/iOGxJuPWTj2MLfHQbhr8x7Gqap8ll6FE8V88xhHomtJS8S
         xhy8h7LozVXR2YXC9SdfygWa0DaNQF7coXuhTBUcgkXSbsJzuY3POT+ij3+g/EZqWFoz
         J3t2aMMPP7SAO0Z69O/ohCKxwdk5F+YxRy/AbAlY+7+SDrn/M17PxNJ7C72Hcko7qahE
         1Xvg==
X-Gm-Message-State: AB4q+uHxb1arqm7gieNJPPj5JN/nzkm3gz0Ds6pPpLwcmLzbb/feekgA
	n1GRrw76T/WtvzKy5CzQrBwozAr+1jDEYE6nDi6Nc5txDc3CHnUNnVeu7+3iy3di
X-Gm-Gg: AZFdTZdQF2otK9jP1MWGF/4VPXBjFt8TEcTl6nOQTQ77Dzm4CstKOcrL/IaxR9Le5yl
	+FmGeUM/4GvlrlWdmZvMci16cMhU0U9NkCBzLd+kf+pDDK2Rxq9KFDc3BjKWea4G73RYl6azMxf
	1elWDTA85zx0DubLWUfRgZVqYmW09w1yYABetePr06W7tMM0Bm/bG9HiB1USArVUY/aeeOfONA4
	gRmSTGhc3kRpLYJG3J7sbzrD5mxX9nl9Z7cac7OLGAaj6YhL10PvsQkBYD0l3GxHctkTY2mFWIP
	ITDZQByFzUm7d4f+y+GGS4Mx8ID3P5urH0JX4FlBGmruvyH/KdxUdWb/3sBMeMgp8gDNvwMAICF
	Bcc75rJY3dnK7Bc0n6+hOeebYtVMT4KpyqaKjf0ql97yVOkwQ3e7b+wcR+TNx4Z0O0f9Zz5mbZh
	6VaxgehFXACRX1W1OAKSauqBuOzYVyL9GgPz6ipPpV2tcd+DtQAWxBdz/Hj3aHTIyH9azkgOMo7
	4k+3VoO77e2Q3yCtYnZtaFiX2ijA7IOrLFfHeftwcxGMesY0DkNuarxYCVy5EsLslg4+2E4zwx2
	UxcELvN5YRRg5b7O1dg9P9Jeq2SsL6u3KGy9cfRaJByCfkcw5U5yWiiML8EQaKANhPeLYwRm6Od
	XI4uyJt2yX9+zzvrGLzprF0Rhjl5kTHA=
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr39407839eec.22.1798704634000;
        Thu, 31 Dec 2026 00:10:34 -0800 (PST)
Received: from sohail.tailed9083.ts.net ([2406:7400:125:ed4:e521:96be:848:1c81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59332968eec.9.2026.12.31.00.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:10:33 -0800 (PST)
From: Mohammed Sohail <mohd.sohail.biz@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 2/2] selftests: net: Check IPv6 echo replies after local lookup in a VRF
Date: Thu, 31 Dec 2026 13:39:51 +0530
Message-ID: <20261231080951.172391-3-mohd.sohail.biz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
References: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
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

The existing VRF test expects a ping to the address on lo to fail
because the VRF has an unreachable default route. Keep that check.

Add a higher priority rule for just that address so the request
reaches the local stack. Only the VRF has a route back to the sender.
Check that the ping succeeds and remove the rule before continuing.

The new case failed before the fix and passed afterwards in an
isolated User-Mode Linux test.

Signed-off-by: Mohammed Sohail <mohd.sohail.biz@gmail.com>
---
 tools/testing/selftests/net/fcnal-test.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tools/testing/selftests/net/fcnal-test.sh b/tools/testing/selftests/net/fcnal-test.sh
index 7d51fdcc8fda..715867ebcf89 100755
--- a/tools/testing/selftests/net/fcnal-test.sh
+++ b/tools/testing/selftests/net/fcnal-test.sh
@@ -2441,6 +2441,14 @@ ipv6_ping_vrf()
 	run_cmd_nsb ${ping6} -c1 -w1 ${a}
 	log_test_addr ${a} $? 1 "ping in"
 
+	# Allow local delivery before the VRF's unreachable default route.
+	# The echo reply still needs the VRF route back to ns-B.
+	setup_cmd ip -6 rule add pref 100 to ${a} lookup local
+	log_start
+	run_cmd_nsb ${ping6} -c1 -w1 ${a}
+	log_test_addr ${a} $? 0 "ping in, local lookup before VRF"
+	setup_cmd ip -6 rule del pref 100 to ${a} lookup local
+
 	#
 	# local traffic, local address
 	#
