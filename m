Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441579;
	b=Ay2yZSd8XQt5HjXr0igF/g5NKXd2ozwm96IagjUCIdlHw2NngjS7boo46L5eHgI913oy
	 NEz0tGUc6RQqsuZP/Beb0AjlOTiV0fNBJoy7gEZdTtPXQNtm371pC8aGsWn4hHa+lPaLS
	 sP7T5zNpCBBxoC4buHLMOKtynCinp9OefCR/U20AfX8g8jrCE2ju2YxXwv5euDmTlPxdY
	 xJYKV7m8j+8Jj8+pzoT7dMgbSSMtWRl346UlcckeQha6tIp4cOyyYBkBkBFWAHx0JLR9r
	 7FB1ej4FVrlyjjc7UEngSBATuTBo8VFSaUMAcVJi+Y2DslP7oZO/O1ykQuxgT1jw+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmwrg+ZCOtTPAAW/4iIpLHqBSTPHyt0NIByTAVMLuQ0=;
	b=z+iSNPsRp3SGTDUHulpO+rtomUATE82w7SK3uPSPHW60CdYQcEcxqPWpGR1W+ICAbT4o
	 btX9wvp3idXj+8AN6OPauhABZ0nMaCqDHF21TIR5GLgbtgXf9iGui4GLfR8OyvwALK1LZ
	 EZqqY38Kh32bRav4szVpNigFSGXRv2XAnaCztZI0c0NBK0S4s8IivXqNOEprQMGYSzbW/
	 qryWoaQgZsShrVZg120jnx/pKZ30SqvuoHSvAI15gqiD/xgwvvUr21zG2LnGaMNmVEUY/
	 s90NSaqblyD4IMW5pSsHCWWwnA2U53fmubvXCz2C053b/P7VxYaDVrRPTUos88HiMCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcaySsdi;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE324606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcaySsdi
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1466623a12.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441578; x=1799046378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmwrg+ZCOtTPAAW/4iIpLHqBSTPHyt0NIByTAVMLuQ0=;
        b=hcaySsdiDCrrc/wTXzNDTKPAiW4LK/XxkxoKkohTFcOI5R/7X2ovlWsZN2u8lvIj+E
         hG+4Ki/SdBelKafKlCJs/K/IVuJpwpPOqF60qYGEOPedxw9ffdNAd8RvsTRASEQwG6yk
         z7X/Rsu+fIJnJJ8+ppSVAfT0Z7WcIlpqb9+I1GonE1mu2WfdWA8hLK4B3JgZfgS9yD5y
         8PQcNAJ3W8zypxqTxaLkrrXl6Vr6d/Iac9NDYHhlIc5bfYxJsrjq5NYqvqWtcazSgx4V
         zBm8SjvR0fAhIX/RtqUdasEJ4/1BhkAfx5A6TWgMtDLpfIf0l8WfLCAg5DWutysQXa6i
         iqbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441578; x=1799046378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmwrg+ZCOtTPAAW/4iIpLHqBSTPHyt0NIByTAVMLuQ0=;
        b=HMH2p0zaggmM6EV7y7MEf5tmY44aAD2C34vZqAW1TZR/IGG4P32bjAaFpE89bvMtgw
         fIyazEkp88795G1Mul1th0VLq6ZwKtxlo4mGUpRtgkakyUddLEH/NGg1rUNJYvNJmOIq
         UlH+FeDOl1AwB7DoHkz+L4eJLUI0oRzXCxb19ofKnUevRRWSCSOPUVBIKGu4CM0VtaNT
         NsbqOdGBLU5tVbL+aHKZQ8qnVQVJKDk6eL7pwxao15lrI9aJ6g8a0Dw7rLab9HxQuJlK
         6q1yQVNXhWZa+whWUZU0WdIxWFaI/VMFTLq/gxYo7MdxfAFlQCMG1bzpu0O3X0hcTSNQ
         AUmQ==
X-Forwarded-Encrypted: i=1; AL+hErE06yZPllJmH9mqzZvPlczoj/g6nKGRTLBT4ZqQH1GsnH4Shx1ihUh2fpcQPY0FaQ7CYWfhk9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXDrsZLhJBoJzEx3rXs2vGlKehFyayoasVHuEAzuMHK1wuiRIg
	girCuLejC7dpkgnGd/HjHDJWbtv3Ci1UUWK9dD3pCITr9kcazJxPj1IW
X-Gm-Gg: AZFdTZcfGG9Oa/70/MjRvv5dy4Z9MrTrJpUZjwvqoeLcUolxQdqgDB2rFlR0Ibu6ci0
	5u82oWEc641g02FsFkDuFXoUfFI9UoxQiZUHOl9fMixg1DjwFion4F5e427VPvWvbWFKR51PMX0
	dmhFeT/k52aTrCraa3zx3GzS96mtQAhO+IUN28UncDL0CobBXOmK/ZkgNaZ6kXLl7dt0dNhmvfR
	ldwQ224SYLC3d1CleuNh6jNUJEWIfDamigqIDPamsX/hfpKo3RhACF6GylDlCFtddi2pRvqORhX
	rXEgO0Ca6qIgBGBi7p1yrHnjBH15v03ds0wttgtcH0lS+c3arEjok94pIKt65MwBZlI1PCCz7Px
	MC2sW47FUcv1uTbNBxhr1oThKpzuLRJW6oG8d8KvE69oUYXjwu0z2u8ROjv38josXngqMG62Dl6
	IYRlI9f5NoXv+oIpRP+BX6xDVJCrH/KIPj5o8dbnFEmA9eoGqPYg1iwGaZKJ9+VhqGzxqlV5ybx
	8Nq5k1lBz9jhuzqAcPmiOFphWpsT/NZAozF0cSCttPz9rJ5Bkh0gegLfWs7Wo5/S7X3s1mqLWgh
	XLuvD9U1uXHZo9RrD8MlJioUbBkpWPIQNsdONJnMuXm3VIwffSY0xVmTwg==
X-Received: by 2002:a17:90b:574f:b0:3bc:2cf:c48c with SMTP id 98e67ed59e1d1-3bc02cfc5e5mr10920642a91.43.1798441578025;
        Sun, 27 Dec 2026 23:06:18 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm32161822a91.8.2026.12.27.23.06.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:17 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] wan: wanxl: free IRQ before freeing netdevs
Date: Mon, 28 Dec 2026 15:06:07 +0800
Message-ID: <20261228070607.1921956-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179835278559.179043.14140298998938242547@kernel.org>
References: <20261223060923.2131214-1-0xbeac@gmail.com> <179835278559.179043.14140298998938242547@kernel.org>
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

Thanks for the review. All four points raised against v1 are valid:

- Deferring only free_netdev() past free_irq() leaves wanxl_cable_intr()
  able to queue a linkwatch event on a NETREG_UNREGISTERED device,
  leading to a net_device use-after-free in __linkwatch_run_queue().
- An RX interrupt between unregister_hdlc_device() and free_irq() calls
  hdlc_type_trans() after detach_hdlc_protocol() clears hdlc->proto,
  causing a NULL pointer dereference in hard IRQ context.
- struct card stores irq as u8 instead of unsigned int, truncating
  pdev->irq values >= 256 so free_irq() can be skipped or target the
  wrong IRQ line.
- wanxl_rx_intr() checks "(desc->stat & PACKET_PORT_MASK) > card->n_ports"
  instead of ">=", allowing out-of-bounds indexing on 1/2-port cards and
  access to a freed port->dev during probe error unwind.

The pre-existing note about disabling the card's interrupt output before
calling free_irq() on a shared line is also valid and fits directly into
the teardown fix. In v2 I will mask the PLX9060 PCI interrupt enable
bits in PLX_INTERRUPT_CS (and flush the write) before calling free_irq()
and unregister_hdlc_device(), and then acknowledge any pending bits in
PLX_DOORBELL_FROM_CARD after wanxl_reset(). Masking PLX_INTERRUPT_CS
prevents the card from asserting the shared line during free_irq()
without racing with an in-flight wanxl_intr() or still-running firmware
over PLX_DOORBELL_FROM_CARD, while clearing the doorbell register after
wanxl_reset() removes any latched bits once the firmware is stopped.

I will respin a 3-patch v2 series addressing these points and keep the
other unrelated pre-existing issues out of this series.

Regards,
Yuansheng

pw-bot: cr
