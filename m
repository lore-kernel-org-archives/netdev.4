Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704611;
	b=SBlwh5qKLkhGWR5+/4bb3l8O3t4kyiySnFkm+v96ZUaP3RoFt8ZzNWQ+OpPOMAnBR2kN
	 5X5IEDpb2mim3VAZbd+ge6wkiYM0lG4/Yts7JFfF5w1sVDoW0S3oIBZFArdbQbHA7s2cY
	 fZ39McxKQoA4it7WqHw63YGwzIfQXhMWzDgvYDiPi7Hp/LYZp4up6SPyvsSgyT/vNLF7f
	 bIyXjwapYcaEdORWZYYtR45VFL46qw5o7XgmqrFlKLJg3CFQvql9BkR/g1HnZVtMikrVq
	 RlJpEZAorxybDRYLOU5QLMagwt7O7RewypsxxPTrHItYe/f4rT1L+M928jYK5x/cfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RoEl7a4QHNezUYD57aXwV9BXzhJqApQGTlucmGPQUNQ=;
	b=jAAS24HvQWkpd0yZZRQyVcERLqHahb1Bs1VcRwSehxOt4AwI0wfS98AQ+8oz4sQ+wmhE
	 c1ZmJnzBFkzEWnFh6Cw6r7NC0m+1cA8SciDdWPnfAAzYjRgfM2S6814LU9ufqvUHm3hSm
	 4EMFw/kCCBgvRqwU1ILi7TXzTS7ZIhvXDV2+nUW4Q5UwB+xRY653r+mRbwmGB6n+Q8U4J
	 fq4SiYiCJCEuO+zy+Hzqfg5QCGU2nb44j6JF2r6TszrSckUiYHjFVBK72O6rEqtEOvv7p
	 YrH77MTwa1+lZ7c0PGkAglhrJqltnhDminCdcJvT44//90mVTK6G4OZkrxzNhilJ6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJcWot1O;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E61606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 08:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJcWot1O
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so4614326eec.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 00:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798704610; x=1799309410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RoEl7a4QHNezUYD57aXwV9BXzhJqApQGTlucmGPQUNQ=;
        b=BJcWot1OrJQtjYiJZIZJxxAi4pk/H7+8+1hkRzkTjookZrgVrlXdXpL+22+DKCqMlE
         ERgbdf4k4FbNw1CCJT9+VhABxIBPSfTcWhXY7EmsPhwN4GeW1BADJC7IS95mfPgqxLWs
         ulOVcdqiE2N/Ood8Rego0zb4EPp4+k83k8Hrk/chON5JLnKuEBGePzWKYoeSOGPVvgbp
         YTJWPqI3/cayM3KkMlKRVhNNXVkdZjC+K1vKO0dqOBigQbe3y6LnnSfSKczmr8JLzsol
         1xJjtz8kzLQZRsFvHsbNVyuiJNCZyRFwYvyCngyI8+TJ9hZiLcWz8wN0kTcSTz3dgevs
         M6aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704610; x=1799309410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RoEl7a4QHNezUYD57aXwV9BXzhJqApQGTlucmGPQUNQ=;
        b=Ek6yHSq7jrsn6divCTOCN51B7HEXzWVdaHXlg4mcuCNzTd9Cr2UCYGCUOPys2vYizp
         th870Twokga92xAPjmOenFRALx+0vpbiogUVM7nB8h2b8aTB8zFhF3YCbJtDNvZJv1Zq
         2UGnzDQNPcutKaRQd9TAC4lVmXZ10LCTPwtgdlXzfnou9NL27IiqOHHzEEAmTcrlYFRg
         qF8ZJ+5TpL7mWtaRdklXvGKW8gboxAFw80aCz2OxFx+K7Di5C2yJfFSnxBOS0imBFuH2
         AzjNnXy+AyC2+KXIfwxGn8tUKsJSU9c6oLLJDy2vMHF0coBskSaNgNPVFqwRisQC5nhW
         cIjg==
X-Gm-Message-State: AB4q+uF08FrZQCIcxFkEUOgEw2BLZgDSUmUiGGUHM6HiTFFyUtlw1m2K
	juV4yCGwniJ8HcgF3tsYoerh3NntuG/TPDLAHt5YqPeKZCRGqkWtAV8RcL7GvIkL
X-Gm-Gg: AZFdTZdBii4lQZ+0/8XFoLX2u7xHUKBswTMFzbV2GDg5DDSmsT445j51o81WLQGuXSR
	KaURlR97rl2+GtUkR1wjxaIol6wSLIfAaJARdcVyc3fllkiouHTcuzToGxdhR4tLB7KQK0fvAks
	Y/6RNbIBVdeIWPEW7O2w9EM/ZU+tRjQcKafnxH3LodGyVMJospwa+LZu+fE7V54nOJc/cB/P/h0
	KEElbuzj0OE3EDpvGEanEU03D+Y0aDL4MAPq2LPc5Y8N3rmHs4wrGa8Mk2gU2HEM5A0Wg1s1RwY
	MNS8/Nsn6/ZpSBLTKjaSGxQAbJNcbswix6JCjJ2da3oyIl3IF3wDojn1whxxIzRQ2vuxkbKMpzv
	UQKIfth670A4xgXH49M/o81iw5N2FTQdikuwrzEiuSYXZS2c/SrbFfPjtb3exCUPyDVw1J9ZQqr
	KM7H4lKuLTN2p/HuBBe+FEO7K3HO2YGUdIA7dLQnA1aGkLpM3ISWdiDZXhrRE1QQq9tvBS85HWY
	bi/5VMqpu/3sVAOGyNgRcMwBlYJOUzgk0tlngIP1GzcKxt/o4Htu3t82yCxjnts1YR9SkxCzGRr
	G2R7p4Rqu9phrck0n5/K00yCVyGyUMrjGpVaiLJlYzW8sNSUsIvvstUaJSGn9Z2zOKpNBNSgNjR
	IFlgApaqFaWi358tzQmCIRQxOf1UioTT/++YUyTRkoVI5DAnHXcFa
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr41672769eec.20.1798704610187;
        Thu, 31 Dec 2026 00:10:10 -0800 (PST)
Received: from sohail.tailed9083.ts.net ([2406:7400:125:ed4:e521:96be:848:1c81])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59332968eec.9.2026.12.31.00.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:10:09 -0800 (PST)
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
Subject: [PATCH net 0/2] icmpv6: Keep echo replies in the ingress VRF
Date: Thu, 31 Dec 2026 13:39:49 +0530
Message-ID: <20261231080951.172391-1-mohd.sohail.biz@gmail.com>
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

Hi,

Please review this fix for kernel Bugzilla 222148. A ping can reach a
local IPv6 address through a VRF, but the reply can leave through an
unrelated interface in the main routing table.

Patch 1 keeps the VRF for replies that do not need a scope ID. Patch 2
tests the case where an explicit rule permits local delivery.

I used an AI coding assistant to investigate the public report, draft
the fix and selftest, run targeted tests and prepare this series.
The tests used User-Mode Linux at f69035c81d74 before and after the
fix. The affected files match net/main at 32e1a480465c.

Thanks,
Mohammed Sohail
