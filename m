Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950669;
	b=DQUnK1jfO4IqfdoXVFsM2f3NsmwclXXKgErfDYDZrEnsA4JjrltdNPoBVG1Q5OOHkMy4
	 yB7kiYzSDfwPaV4N2NmcUcYwJu29qqgH/Gs2tZtZVKRgIGfvIcLbTY6Z2mL9kreSOHypT
	 mTuPn63FC/abe2t9mvxLeA6dPIi2lCoc5drneatzOsGypZjT1rBcP+nuZxy6JWqI9FcHE
	 q3nqNH9nhAYpkvFMme1vn8oLBs3Kc9lk6W045TXrk6Spf87xKhvKymEv2OStCe8o+Q+F9
	 Hz6P6KhlNXMxtEW5qnjlPhfs7ynRAFAh1sX57scbN6wR6wISg0g6972ViIIxw6Yf1tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MCTYfYjRlJKhQNG2Ch7pk7eR/L1pFmuRS2yhVigrC1c=;
	b=4rV4LXdAKTpiJ/YraJ87Z+NB7D9iTMKG7/oNcC5Yk1k+0WqHZT0b713ghAhGx9Jd9Zdv
	 OjxMmYZahHLW8qZEJb9+Yh1+/IYPIMXgepdJearJFe0L7KNccHF173A+34zGrm2c1qtYC
	 Se6Y/OeGmCDtR/alYbCIQdQxsAUEHSk3x5of3xgNz6DwTJ6qtEVW2hoHxFO2ipq1/2wOR
	 hAQpDqT9UxyLbUWKFcH56mpapeZJlP7V2C2g2BiSkkAxFFh4TnOHd4KurJnIBLREqH7aH
	 HMx7uYwiZoh/IAYdMd34tZb9z8jELX/U4dVTdKLX6+CedjaVBtHEca3wf505avZogcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbAKtgb2;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEED606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 11:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEED606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbAKtgb2
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so15586167c88.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 03:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950668; x=1796555468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCTYfYjRlJKhQNG2Ch7pk7eR/L1pFmuRS2yhVigrC1c=;
        b=MbAKtgb2k4xjejXYEVETUBgh8Q3+nTws4E7Q7s/dyiJ7dbV3/6LdP8qYIrXK8kcLol
         GeLgufqqFT4E4s0RthILYVCSLcDbhEb+ntMIGzRUsFZ61kHAkwzPcBnMFuSAiBl/7InU
         dcjyv6yAIiTeodzkmbhkRMr9ph2Palv1gSv1qiDGP7Vca7kiMFG87aXRHkwHXl2tbFou
         2eGMICx6dD8J9tAgzLXir0EjfVTAY1KT0x54S/HMYyCYZTGNVXjI1loSAsiBCEbQXbfZ
         XwAGF6EkfRPV7l2rUoceGYAymdQAp5wLPEYG1pkwIHvtTKw3jbQOrLGloO6cUAoIwIZd
         BlTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950668; x=1796555468;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MCTYfYjRlJKhQNG2Ch7pk7eR/L1pFmuRS2yhVigrC1c=;
        b=pKxdoOaYMtuewzO1lw3sWmWdIjYWHU8MegINgn4l75cM/ygYengz6g1K/vetI1SiTx
         DUvvhZB3PU2ornbZUozU6sdHtOBORn0S+9yEg80to/SQOPOoewdvA3dXWdon8Xjk/vJQ
         B/JLVicmab6FdkuKTrDVJhQE44ReDQwMiEKh6vu5hgxQjhP03lFjwKnyMMqv+Vre/a5Q
         xViu9EE3P4wkBv1jjqovF2yQLy2a46QbZDSfmj1DVdhytjxKUamNqhd/LFowPvGsn3eo
         /E61ZrW6PAa8uH2VpLAXMysvd56YQgCJvRcogAOuYNvxq5WUiASnvvZe2ii79rda6LFd
         pYxQ==
X-Gm-Message-State: APuU4Z+LUcQDpRrBtDkK8NrmlFTyVi54yHenWvZn0r7R3TvWKOcTRNgY
	/Hmv6AXxmkPmMJgdHZr3ozXyv8xEsg/XHxPsVV2rBnn8ASxgEdYBEgMP
X-Gm-Gg: AZFdTZeYZoUitdI3QKe7jGe07mt1nddhE7foAVFN9v/gYXw/BTNWOZprrxVkVoxeAuA
	+2aoCcr04eI8NeogDXs4DvOaVHGiyCP8oczG/WBBuZwBzCB5ALQMpVI9Srn6NwHfIjNLEZ2Fo66
	qKQK+HPFzWUT8j9Ls/MFcktkwRjYOInDEXWpcXr/1kVXqvQzPq4b1SqwhNv676FU/a3llxDpF4r
	yOyO9gQvRagu4ZvTf5cP8i+VFuI2ZMUo/Gwyf7LAlGfUBZ578JQJ7QBhhsdRq5Ur14MPMmG6Tp/
	HUJbpZcpiBf8nH21Nw6g+9iSslWenqtrhbXGzZfKJwC7f/K8RNee4YfNiYZfMU3+nyWU1zxvtEi
	aCucQY7b/V+aVOmKDb3CuaGskPlwfbdvpI96ldYPwGEuPhB2cB3XsdQ0aNfEPpNyxJMsx4YemYG
	6bunhziRVgEqLDAIfFRJruuL/4KKXTaA+dmTSBQON080Vt53h9Mc3rGT12LuqtABhkQLSjNoCjq
	IItFSAXK5qlsKRdA+FcH88nac/XHAsM8Vavnt4mb+vTfRWPNNZwB20GxFUTKWFIfK7GcWAjGGjY
	NqHWBeH5RMevdN1JadKsoBPM2bAKk+NV9280wVUjWBGS+w5iUWDdKlzrgIQzIIy9tgaJpGEbrvM
	RMD0DaAh/slIaJAQmC8IdrqBPQrfUnX1pSnEUMCozcy+SvxabkhtHlg+9lPlVp3ozbO6KL9Fb
X-Received: by 2002:a05:7301:6181:10b0:386:b2ac:1f17 with SMTP id 5a478bee46e88-386b2ac2832mr20831681eec.7.1795950668011;
        Sun, 29 Nov 2026 03:11:08 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm81277415eec.29.2026.11.29.03.11.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 03:11:07 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v3 0/2] xsk: handle two header issues
Date: Sun, 29 Nov 2026 19:10:54 +0800
Message-ID: <20261129111056.11124-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cover more potential mac_headers cases in __dev_direct_xmit, including
xsk.

Initialize the metadata of headers in xsk.

---
V3
Link: https://lore.kernel.org/all/20261127105347.72997-1-kerneljasonxing@gmail.com/
1. add Bjorn's R-b tag
2. address Bjorn's and Sashiko's issues - return 0 instead of falling
back to software csum which could lead to bad exceptions like skb drop.

V2
Link: https://lore.kernel.org/all/20261124083520.45547-1-kerneljasonxing@gmail.com/
1. address issues reported by sashiko
2. introduce 0001 patch to prevent the changes from 0002 causing ICE
unintended buggy behavior because of using mac_header in ICE.

Jason Xing (2):
  net: reset the mac header in __dev_direct_xmit()
  xsk: fill in header offsets for TX checksum offload

 net/core/dev.c |  2 ++
 net/xdp/xsk.c  | 51 ++++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 49 insertions(+), 4 deletions(-)

-- 
2.43.7

