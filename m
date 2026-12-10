Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905811;
	b=G45nkTbPP7OEfvlh/bYv3LbqZdlYlTHCewJjqOtqWaHu/d6DsqXaRdS5s1vcjH2C1id6
	 7tt5/ODYTCdjbyqjSVs+WtoTviZj/Xh4SUZij6cUtHaDD18ZEpNoaJFz16UPMUGF+sf7M
	 a2sEqd+eQ+zxII4SOXxLbsBta6r/9QuAV9Zdwk/+IeFUYz0MllLToJzafXMpCkuXcL/IM
	 6i4PZPzCuNgAW4bQpj6mKPKjSor7FfxFMS4nk9VQdxEXy7gGO/22RmG6Lem9+oQ1/t+7z
	 gVwPED+AamcEHpruN4sZTrNtNtO4O9nIgb12U90+6XnN/M3KpBZnfEtpAmwNTmwDqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yOSo9gVc6GvGHEgdCnEsbgR0R3vwXUQNXYv7mJfEsQ4=;
	b=4rSbp4Cs3icvkXmKqwDxUXihZ1M7LcfLZYMAALVzjD0tq06pBpZc+LqjqvlCp16nYOZ6
	 bkmsaz6jTa7ySeKjPT0X3yi6fKU0hYpSXDKeMZvvsrr2NSaprPWtG/ux7ooAi9cs1GUrG
	 91IhDPy4lf4tDrECkoY61CH5VSpItlHgGPCyg/sIpTLB19S4vXcoQ3Gt0D4zGXB7AHoNF
	 Fx6sX9l+7F6yhuezS28Za/DoMbXUZOadaP6joAqHljXBI//NnmibCAaDvff5iKPzMpQNm
	 DhfCysMTlfIGl6+NtV39Ggvw4BBdoS+NKy08Flw6WevbNY30ipMaACBwZ7aihjocFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB9meWTt;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CF6606A327
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55CF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB9meWTt
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so3284604eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 04:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905810; x=1797510610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yOSo9gVc6GvGHEgdCnEsbgR0R3vwXUQNXYv7mJfEsQ4=;
        b=QB9meWTtxKlavEBVvu47cmNvfqkbIQtSBJgKoKalNC85B6XH5ZIqY8JU4jGbpOLBbv
         v2FQ+IWvszEbeazw6RvFl9X0F7y//v2WlotaKjHeSn8aiwQwsTZIvQkYRhmnix1o3PfC
         SNMLplB4pPJ3fdwinPV6rhHF3+GW41CGWQFJ7VXJUpp8Pj0TrhoZXGVMGia7XZmPuGKL
         fnu1qeFpB3PWuYSxjEypbKyGq0vP0rI96W/fLk96/ZP2Uq80T8fMEqZafAB/ZzeuDkgn
         A9/B43fSrK/y/ojcYtKBPd662/ygxQOBZ+Gs0o8zQSHxTbIsDiuEl0Ti44rt1UUpst26
         GkXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905810; x=1797510610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yOSo9gVc6GvGHEgdCnEsbgR0R3vwXUQNXYv7mJfEsQ4=;
        b=fbrXP3QabodHpCUx+4vaXILZMbaX8ovHF/2S5rYk1k9txr0JJE44Tse8Qc+7ZWv/As
         inlGbf0+DC2vY9ONQo+e3RwIlTMR1bedwWu+MIyZFis2yZdSVSpWKIYfdG0WjnF/8f92
         92o4SkcUVd64+Yn8z3RNEAKzEVkSAAbBNaUbhMGgPrapYsNn5yT3JSvr7T1sVMkCVptF
         LhZohA4mLJfFhHd6B2TH4RAxlDSoblcO7h9fvoAkyFkWNYJXIsYTHLRQeGA3oG4c5erZ
         CIfjZzSmTNJv1hB0TWla0fd9Z7ceyGOh4gkLRC8fDFeoQVdQUISrQOfJ3YnXjjCT4luc
         qnMg==
X-Gm-Message-State: AB4q+uHvzQ68u86g383Xoo/BRs7dZT4jebw+ssyUlmDXIhWJsD/J0ITZ
	U3E82nxu5qZm3+lZ+uv9TkcFk5wZDv4eRfiXDNUv2k63MdyF1qwa42KaZbjgTnwnuuE=
X-Gm-Gg: AZFdTZfemVBCWu0uBq2sA/L3LfXsLNVCHiaXT/CFNLLpV2dt+vRj4KNBjqaYIHo8xmU
	6Ejp70b8XO8h/56QiH4/FvRLcjRCduiyv0AtMu6gOVZIJC4b4xaCciYa2lQEabneybXdhupyt0r
	XmxOIVR2qFeyrQgoGH1At6m0lfoPw4LcDkkoUR6U9yG5w+BlHuHarCqNL7ZqwKDu+ax3gHSBaO+
	Iz9wJu4z3/FouPwOORZkqsP1UKkMRdpVhSHOXANeJTg+SUmtThsx9yzoui+bFj8otaQFDxxA4Ai
	r2A1NyXwPKYNwh81t/DfCydDsDKaGox5bAqQI0S68LhUiM5qd8B2H+bN/h+Rw1bsDgPEXAE4sKy
	Lf/a5etbsYod+FVdOaW6iAqCUzV+tpk3II1yynFT5cLI+T77l5d0MjGHFENqOHx3QaxO+nIPAq4
	pR8l/9/mOKmtT1McswbfKXWentPqQ+wzUkKwpuxFYj0cecjxv4SLj7uQI6E4EKbjIhilSFA6JJH
	a25k6IXil2J16caYu2DNBwKEgRZm/ilDXlICc2UVWqCduoUEKukfM07xZyu8Cl+XYArSly80ZxN
	p2n98lC5rfkHk7bOw0b5nIDF0KHHSHbuMblmG3qJDI7znyd5eOBFxvJDTZf2bubZnpHSfO57Fn3
	G3tX7t08oosRCbTGqSoH+qdjpYZaxELkugXlWZvPtkY9G2Efi
X-Received: by 2002:a05:7300:a145:b0:373:5561:8d06 with SMTP id 5a478bee46e88-389bc3bd6a8mr7338331eec.37.1796905810242;
        Thu, 10 Dec 2026 04:30:10 -0800 (PST)
Received: from knomputer.. ([2401:4900:8f55:f867:353b:ca08:9f30:58ac])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm19460458eec.21.2026.12.10.04.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:30:09 -0800 (PST)
From: Anant Garg <anantxgarg@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	jiayuan.chen@linux.dev
Subject: [PATCH net v3 3/3] net/tls: don't use the TX software fallback for RX-only sockets
Date: Thu, 10 Dec 2026 17:59:38 +0530
Message-ID: <20261210122938.75109-4-anantxgarg@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210122938.75109-1-anantxgarg@gmail.com>
References: <20261210122938.75109-1-anantxgarg@gmail.com>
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

RX-only and software-TX sockets lack the hardware TX context
required by tls_sw_fallback(). Set the fallback only for TLS_HW TX,
whose mode is now published under device_offload_lock.

Found during an LLM-assisted audit and checked by manual inspection.

Fixes: c55dcdd435aa ("net/tls: Fix use-after-free after the TLS device goes down and up")
Cc: stable@vger.kernel.org
Signed-off-by: Anant Garg <anantxgarg@gmail.com>
---
 net/tls/tls_device.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/tls/tls_device.c b/net/tls/tls_device.c
index 5cf5d62db3c..6437ab2b878 100644
--- a/net/tls/tls_device.c
+++ b/net/tls/tls_device.c
@@ -1351,7 +1351,9 @@ static int tls_device_down(struct net_device *netdev)
 		/* Stop offloaded TX and switch to the fallback.
 		 * tls_is_skb_tx_device_offloaded will return false.
 		 */
-		WRITE_ONCE(ctx->sk->sk_validate_xmit_skb, tls_validate_xmit_skb_sw);
+		if (READ_ONCE(ctx->tx_conf) == TLS_HW)
+			WRITE_ONCE(ctx->sk->sk_validate_xmit_skb,
+				   tls_validate_xmit_skb_sw);
 
 		list_move(&ctx->list, &list);
 	}
-- 
2.43.0

