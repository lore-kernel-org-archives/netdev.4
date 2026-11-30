Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018216;
	b=jqil3qc1ozS3WUYtNDCEPZ8M96atisgR3CAHjgSMPNLDQDU2jfw9mZuvv0eu+CBmJWjK
	 nWhs4qCcNU/mfMW5KGDToAtHPs0Zw/4VHxiwekTrG0PZBcU7bS2RfbxyNyerht0p+9QvH
	 5KscG+eHdJbQRXFxGQOudH4qMd5SwzjzN3RbVWlGIlVGQXEAbhPbcOPItcLWyD2WkB1aZ
	 IANuJWqYXx6roM9/N4D6qHjEBB99wW6gXXQGWy5503VYusPM/RQgirx9LnabJuyLQhV29
	 KthTyDlyrTI10M194mf2DAhi0pFeLTR5pyDxc/faarbfNNd30nVg0EpAFaGS606Y8kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cvbg7ko4qmdRbCVk1bI6RlmWE33urGtDdR2bVval5Rk=;
	b=GB8uvWF102/ifW38hYf2tIM32d/v0SbKm88TWlJ8eNUYef/bB9FJ88+jeifT/7WO5pJl
	 I/dXrNTGwHHeGY+bQVg2+eFmln2MF/U07FEh+PMbVjXaO2BY9FC6tBUMGQCpH+zC1MG0z
	 bN1Z0LySO5lSjItL84Fke7/EWP0HKWyncUoX4xvotICWpM+xRZJjI3VTA6DV6/zvviOoY
	 IUZfDPLVE0nTj92Z8FAqRC4SHYBAqYNrRzPiiIJ3J06ZY4rL+CYKLFVSPWeCiXRajvvlN
	 5+/4UgWu2uPlKIGl6c6SdY8zpXhKXHWCSr+p/nR9b378l3Af3hoAvvhUVeQioNaYpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBF1gPVY;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8402D606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 05:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8402D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBF1gPVY
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so89843a91.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018216; x=1796623016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cvbg7ko4qmdRbCVk1bI6RlmWE33urGtDdR2bVval5Rk=;
        b=aBF1gPVYmZom1OQN7rmTplxHCX9dXZMQKYDo3gFdg0s/9safJZiXk14x0DML6+/R/n
         cCdX2kYdXFcVPnst0hWBxyJuYMmqbHgPfvM8b6vHel+GUyM/r/tilTCpl3kZRmKsFATN
         bRm36/TbPSmiwsmm7Ig3dGqaUN0/AH6ioH+f1D80it+/R6LuP/7EtE2WJdzDKp4isvcV
         aZbaT6kW2LZcqoiHFtTH+YHQ200VGQ0t8Ao5nHIkT+B/mXkwmO9NDi7peDYeIhuxjxBU
         vb05LyGEDRHzR02UnWNhd7E0YwPZLXzaq3eVkAwVf4MT26NpvnXWAWm6qliW3UVMdZFT
         Y6jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018216; x=1796623016;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cvbg7ko4qmdRbCVk1bI6RlmWE33urGtDdR2bVval5Rk=;
        b=IvMgBVNA34d7z084MEuO16n794eTQ2d1AZ498xTQO65RVEZfcSNnuAHBWxK53N3aLQ
         WEGnwqHEiG+9IqWZuvk2H/C/Dzf82K02GkKotGSq65RVuClLXHB3FHQZ9GgxTYQ9GN+K
         S/nXMnN1MG7HJnnIR+tc9zPlWXSfnpcAMfdkZd7mG2WoGA+Iq84HQ3W4x0JjR0A/+yHY
         r53SbzzXsMcRg8nkoeu/awLLavJiGhh1knLm8HerNcX8AUpA0FSDaJVQ3Q5knpy8lyFm
         rhK/1RVklWE2GoMs83yX10AXXLcHihBpwNJpBi7EnwOE2IJBIRZU8dSFXlB3DMNwddZI
         7IvA==
X-Forwarded-Encrypted: i=1; AL+hErHB0pAMGdy1OiKhwa+b9F7SCorC6SyX1JOsf4a6XM0RgJ/TSSR8VJi0BEM3Hb9uBtkuS4saAvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IuYJzD+Z9sJp6E1W0RqN3RZTYdL3j8sBo325U5x0l2dNTtGM6
	Cu4cwGutcs04NVwldlRz5OjzWqtv1bnM2BEx9agC9CdpDgOe+YQVUL+3TE7Fkw==
X-Gm-Gg: AZFdTZfgtJqi0/jWKDITLOOhHl/yEBMlVbrVilrCpLIRFqlO02MiinSIbXnkZiLj5ac
	zK4n6bqcB22BPOE7OYuad7ovwPyVwFERkI/sha4fFSB1RGc5Zu/NrOsGlkzzxN+FDM3BmF+jWDn
	o7T5RIU4XOQV8WcdM4D0ZkdMjpltDXGxK8Y+8gNFC1fDbLpO8R5y1coJphRlMe2ucHsRSDV/3xp
	wgn4TlA9wfECVh1iHLjA2SigPSIFWRgeYa9xZDHyRMGm+3AjxaP11L0aXLXMv05dHo3H08fCmsP
	j+yiPXQls0BBCYhM2MlPGRd7e/4yoy789RC/BMVtFQgGDNzXksQaul/d1i65N1k8MA14bSi8sHs
	IIjEW6abA4y1TwrbuxDluUSbKzHfYHpy+hPBtBLk/WpapAWRbFeZsVhMb5pC05VJgbNReLwJoNc
	jaYsgBIYymbY5G9n8tmg2Do4X1Od68V2Ok/yGhjPai3Wq8poYkvs8DLuq5E7tYodPWSy7nv4XIL
	nlIYe/m6L/099JtQpgiCHcuXhcNK+H069aFCoUiKCs7JbxM53+xPeAuuPTvcc+y7Nm57N6i2A5C
	m06BcN/VebeDsbUviN0LqyhnczpJgxK4tinWwJptPt/GwtcjaQVv2ItRYg5KT+3UV0CyGw/ADFE
	pLdsUqze56DSr
X-Received: by 2002:a17:90b:248e:b0:3b5:35eb:5e85 with SMTP id 98e67ed59e1d1-3b535eb5f39mr7412796a91.2.1796018215672;
        Sun, 29 Nov 2026 21:56:55 -0800 (PST)
Received: from d20be28ee783.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm50685765a91.4.2026.11.29.21.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:56:55 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Breno Leitao <leitao@debian.org>,
	Willem de Bruijn <willemb@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/1] netdevsim: fix the inverted queue count check in flow control
Date: Mon, 30 Nov 2026 14:56:49 +0900
Message-ID: <179601706910.5004018.0000.310885856232254824@gmail.com>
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

nsim_start_peer_tx_queue() can wake a TX queue past the end of the
peer's TX queue array after the device is relinked to a peer with fewer
TX queues; KASAN reports a slab-out-of-bounds read in nsim_poll(). The
cause is that the queue count checks in nsim_start_peer_tx_queue() and
nsim_stop_tx_queue() compare the RX device's TX queues with the TX
device's RX queues. The patch compares the right pair, which also keeps
the woken queue inside the peer's TX queue array.

v3: fix the comparison in both functions instead of bounding the index
    (Willem). Jiayuan's Reviewed-by is dropped because the fix changed.
v2: https://lore.kernel.org/netdev/179528809256.2009509.5007624677973207521@gmail.com/
    send the patch inline instead of as an attachment (Jakub).
v1: https://lore.kernel.org/netdev/179505710275.3511681.13434978152402269948@gmail.com/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype. With the patch, the reproducer from
v1 no longer triggers the KASAN report. Tested on net e2fb9368a416.

Kyuwon Cho (1):
  netdevsim: fix the inverted queue count check in flow control

 drivers/net/netdevsim/netdev.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.43.0

