Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461513;
	b=fP03rR+nT2T0Kz/qHef4mMJM2tuNNEvjGkjk1uVSqMEyIQ5WFsKiGFqI5RdKOkun60Fr
	 EznKzXTtWQLxMXhbBiO3ug/kwXMBqrZwXMSBlMltFGcI6yFCu6fiWnsPf7lE7h1UyYjvd
	 qQeNEByIDKQmhahjCFEvlt2Ww/8ZA/IDvhM20fITZCN2jCTqcPbJduWE58BFA3seKFfGG
	 ZmBe7SmXQJhuN41a/aVcL0fFa3iwUWjvbFzrhTc8pJqa789NVsw+r+0uMB9UajmYiksMA
	 l9it1typ7asFSupxEeKTfMYnj9KD34mfu+bU4vahLohpJriw+0CDSBPNZ6iRdtvTWsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hpkiz0oQtkdRNzB+2/Vv1gIFR7jgPSpQWWsXfSBZyMw=;
	b=1Qh0JYnFlF8QC9qsiQN7sDhAKgL5XkK4qHaEGRZIQFlv2djbOHZgX3rXSw0PWE7d4/LP
	 5eO+kM8P8xHbLAkg//XDUNrwzGPwGAzMg8sPcgTrjd0PnMqoCVeye4mitIAeYxnsNQyB4
	 rdzPA1VENHcmGsCRG8wou8oQFXV8BH24YbrbvWc0ov87628AxUx1fagVdsSrKG6ghSXxm
	 tdN61li+hy5xtqiHXBI8UMYz2nKIxEbhpAximDY7qc/P6UYBcsyArBkRWfhn74zTcUH5r
	 bxWzOuYc/CqcBjvkPo4i1VnwvvCQ80VB2n+p4jdsmwRnk7HA+s6FCsGAb7dW2WsqOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+vuw43b;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D342606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 12:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D342606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+vuw43b
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so36603915e9.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 04:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461512; x=1799066312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hpkiz0oQtkdRNzB+2/Vv1gIFR7jgPSpQWWsXfSBZyMw=;
        b=h+vuw43bQpmoA7s1gj/ykGiDybs6zRvaPykZWxYhbH8hS+Au3V/viOSDQFMMsx2STZ
         /inEqNbUbzAR4jIWFzJ02fp+5O/zgTTwGOgbzRTMwjj4jFUmfUWonsDdnuJ4dNhIzJNg
         K9jQVkpD+pRNFE+Md3ml0dfrxa7Abk6i2ZCp0Lse2KMtzQXNma/3t/ZK4MvRVx2m2bBx
         u9nSeQtLvsesBcFQVS6n7Z5xjw2ehyJnY9O1qbA66CCoieW3sF0lubjdh70veRWyDbHZ
         F7Rqy3eDj3e9S3csjwl4bmwOmdxh2aLk8xFa92EAquG5jab/NWyYoJgy06Sgx09UuSq4
         RBBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461512; x=1799066312;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hpkiz0oQtkdRNzB+2/Vv1gIFR7jgPSpQWWsXfSBZyMw=;
        b=HjuXpelasA2tU7V/INAulH24b6SH+auMphiSTKq37iibCr0jcWw3q2Ws0+ov/09cXT
         /GdwrVk0B2Wbo7IWZTp/XzIAoe+DGdi8ep5w9LdkKOY3swAZ2wwP5jFl0uIr/6xAbGod
         v9z/5vDzd/UQKWmhY/HQpYIKagwOU5BZrPABgjLnoq36fGzOtzckULjc3J5TvYx00hlI
         qMV/6vRaCSoKJdZFtMABZFTfcxgWg+ovuh5bqBAemd6ZWv0ZSF30riv45QGpmdFbmFSG
         NGBsfrg9oOl5rdhcdg7bUBpMLt1cx3+6Ifl9bR6CIMacMxU721AycNuXvh4HsjXkUfZr
         KQ5A==
X-Gm-Message-State: AB4q+uE2jKLIlz4tD3396U//ondUSeRGRN2wQ2yC14KsnSd3+pQTCPAn
	0C9tGYiKhc5OKeNfpeoMuMX77zINiAzL8zjpEiK/MlsXeXfnga/dyVJ9/Nu5w8Hl
X-Gm-Gg: AZFdTZcH/YxKLEyVZnTNTp1QxXemz9moHl4xqsF2hflLlgXglLlivDH9NgUMEcR7SwH
	PsoB6+XCEF6W2ZfgxID4dxZltZncp8R8muwaTUr8PE8TPDvHKLUArSAOSOid2Oa04E3QK/xIwEZ
	8+SZ98HnQpEJA62V/uHhmMpsTX8rEjgFkiCKZr3CPYQGRycTsB7YJdvQhNXw7wfWDbb0aLIwPRL
	OTWMpd1EcLMeP8kdWqZnKpjTvkMkZtKAXqTj8LyECPSNOMlTuNMerG3OTT30bZKTMIApHDcGjD9
	Q4JX8Vuw46A1BNR6eGlxi7lGM05OPviKVSDOp5s+fYB9KMietKtGg27aBbpS/EX8bmhotEHYeG4
	3kWCMhlPHH7LFGwgnt7q98G2kfKy240RGlcuxcHH/p4QcseKAQ9k9WW3NnoE4lrNR9LxRuXBlqq
	/On9VH01OtMA0LbXCuwSypufnxLG/uRmsbL8EWjEvAl3+Oc/bPQ9ybBvEOgw8MYe93aSLMERqaS
	BfuMmfZmisNbxgahsMGjRX4fCOEMw0qgNryVuusp6mSi3cfU242PctPGufC5JdAmMk4AugtBsb7
	vtG2M70oqYUmo2eSEN72Iq/HTXokMtsGuOBZI/+eo3C7WQhT3yUwW6/44Fvd25YfblCvZjDmb4F
	cZwwXaBGqlT94Gn4EgvVkgeDpCRsXoV6iM7a/jBlcYbaG7vYl6w137sEfkleyyXlJHMzNmJPBI1
	NH
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr330748765e9.23.1798461511574;
        Mon, 28 Dec 2026 04:38:31 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm53500543f8f.38.2026.12.28.04.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:38:31 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [PATCH net] docs: tls: fix name of the TlsRxDeviceResync statistic
Date: Mon, 28 Dec 2026 13:38:27 +0100
Message-ID: <20261228123827.2248746-1-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The counter is exported in /proc/net/tls_stat as TlsRxDeviceResync,
but the documentation calls it TlsDeviceRxResync. Use the real name so
that grepping the statistics file for the documented name works.

Fixes: a4d26fdbc2a5 ("net/tls: add TlsDeviceRxResync statistic")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 Documentation/networking/tls.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/tls.rst b/Documentation/networking/tls.rst
index e07c1a001b21..97cf2f6bc7c3 100644
--- a/Documentation/networking/tls.rst
+++ b/Documentation/networking/tls.rst
@@ -324,7 +324,7 @@ TLS implementation exposes the following per-namespace statistics
 - ``TlsDecryptError`` -
   record decryption failed (e.g. due to incorrect authentication tag)
 
-- ``TlsDeviceRxResync`` -
+- ``TlsRxDeviceResync`` -
   number of RX resyncs sent to NICs handling cryptography
 
 - ``TlsDecryptRetry`` -
-- 
2.43.0

