Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579248;
	b=JI6IcBHcoGC3jrQAYegtFn0haqse6hOyahHY5z3GpQ0KxMqgklh1DIJtSDNVwySbmVQK
	 Bxepf/kso9wNK8eGQLTG56jT2oU7Q2isUoGeUqVQ9nKkpubQ/Nax8iOdZ5Ad8NXo7mMnM
	 YAG9hfStcaUUlaOV5XtRJ3xFFv0uwwNcX5QMMWeq7wFCezTE3DzwbuxPbwvQMRBOHHtX2
	 yiLewbOmCzVn2tSiDTvWBLgpdtXfYnVKQ53wDpG/1gKPIO49ub0CKTfh5zZIQrfiaKOme
	 3/CLAuXvVfmtC1gUENpDuIEEUplXAJbbgEE/Nrx4x3h8qgHC5XtV8fYeX4TBXn7Ikgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579248;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=X0PKLvQrW7c6mqXn7mdABE7bUktKUp1tfUJqWPMHPBk=;
	b=Qa3AhK9NhknlqTX/p6vLDrWYEjA/Xdf1NCcjIxKkDw387nZwlkkEmvFOH/4FrVO71jqv
	 NTGbw1gTBq29uTwIlJk2XF7BTvfxJe+1lbuCDyNVZuWnNCPO7c/+XRSs4KfODVAMLNJLM
	 4KPD8AxztgMj9GjVfjRfS5AMr+ZAmYsd8lTyqrRFWNF+UO/8HypLCOk3lZLdKnM9MPQot
	 DBh5mtkIF6LqicZyjKQMXjXy7mBej2oVqkZwssGDZjSl1loeQYtLsMU3zy3p8PJOYJs3D
	 4vo5gAHwmDK9a8sPY5qc8fUrUBNkc8lrrjErsKuO6mNfMuMYzf4NppaXE4iSBLuC3Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=c127.dev;
	spf=pass smtp.mailfrom=c127.dev;
	dkim=pass header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=fsm9gttY;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MBWRrJts;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DF6606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3DF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=c127.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=c127.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=fsm9gttY;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MBWRrJts
DKIM-Signature: a=rsa-sha256; b=fsm9gttYhtjWyTboiU+Q0t69rzNxQOng3cdKyCHimWDf1zq7a157vhnttMRJU3ED89t5+lVwLEg5OoVD2cT1F9BRHy5aXF4LGQl3pVjO+8kAyc5EwlgXh84Ah7BDiLHv8UgywYcZyk0V+xij02PDZrurmT17wGvoB/xQiBA+eZPGbozDrWotMrMDO3qYT36oicX+WpzPEmvFzJBDsGj/OSaQb/p6NdOfKBGLN+qAGt5VW6GfVnHIQVt/QEhKPpQ0Bdqhmp+TxqtS06XQopNHpR/cANPIeYg8r8LSV4DHdUr0wnsuSEo3qJY5vHwRgRO3+fr9cBB6W1c7usBrSgps/A==; s=purelymail1; d=c127.dev; v=1; bh=X0PKLvQrW7c6mqXn7mdABE7bUktKUp1tfUJqWPMHPBk=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=MBWRrJtsj+ogjfONBaHonUKIciGdtVzy2e57mXYEzIjHMloBz/5NZyuhCJtLUF8dZn6b7YxAT2f4dicKZqM5Q3FG2AbY71B4NdbmRgAoqFy5vgK11P9qe6NuZW8BRN3va0G9DEIzImTxwbhJcNvqjGT82C4rH0lX6VA8ND+3N3F8qtnU+O4W4dp11Eo0MYFqj0dhgVNqOPc8Jz4z73rowAjFddJhYfoF7Ow2nNrcYZ6VrdaibwtArWBKKu5NgAGDcArIc0u+bcIukWDCCLrgB1a5u476B7BQEdZ3yT5rZMIzWoRKzOmpkGpogTU6yUiDJwNdLYJAMJp/JBqHbns7DA==; s=purelymail1; d=purelymail.com; v=1; bh=X0PKLvQrW7c6mqXn7mdABE7bUktKUp1tfUJqWPMHPBk=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: netdev@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1849589868;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 06 Dec 2026 17:46:56 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	davem@davemloft.net,
	andrew+netdev@lunn.ch,
	maxime.chevallier@bootlin.com,
	me@ziyao.cc,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	zhangfeionline@gmail.com
Subject: Re: [PATCH net-next 2/3] net: stmmac: add an opt-in MSI vector mask for NAPI
Date: Sun,  6 Dec 2026 12:46:49 -0500
Message-ID: <20261206174651.210536-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179650307649.3148.17022466268731706828@kernel.org>
References: <20261204203130.287919-3-contact@c127.dev> <179650307649.3148.17022466268731706828@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

> What happens here on architectures that provide neither irq_retrigger nor
> CONFIG_HARDIRQS_SW_RESEND?

The event is lost, as you describe. In v2, dwmac-motorcomm sets the flag
only with CONFIG_HARDIRQS_SW_RESEND. Without it, the glue keeps the DMA
mask and INT_MODERATION at 200 us on MSI-X, as today.

> Can a completing TX poll leave DMA_CHAN_INTR_ENA.TIE cleared here?

Yes, the code allows it. On the board, with napi_defer_hard_irqs and
gro_flush_timeout set, I could not trigger it. TIE was set and TX
interrupts arrived after each run. In v2, stmmac_tx_timer() does not
mask TIE while the TX vector is masked.

> This is a pre-existing issue, but is there a napi_disable()/napi_enable()
> path that never reaches stmmac_start_chan_irq()?

With the DMA mask, stmmac_setup_tc_block_cb() leaves RIE cleared the
same way. It is not introduced by this series. v2 limits the
napi_disable() note to open, resume and XSK pool changes.

pw-bot: cr

Best regards,
Johan
