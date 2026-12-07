Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653134;
	b=QhtxF99R5kG0EkTNBGCTRzN97IoSezsZtYy4q5lENFOoSTEtgvCv+mAWhdmgzonncg97
	 SkQR/ELWMKYvoPVhpvwBzYt51I5BqEcv0IeUHFqgSRH6mqMT/l+EAnHXH/R5i3c7MOFg0
	 aBOvLNxhyriOwc8u6zIKGkLnaSTW7eb6Uovptq9h7b38N3me7cVcdiBlhPXk/rIOC4+RH
	 vukHYucNnG4ePm1h0NVBHheCdiIfn5I9BFFjJEyrBBn57Ci6/jXlb/GVd3uKYOlepoHTi
	 WkZXEjwgCQdROOvlQui6pbaBqKxI+k7MoAztoVY6P7f/5TQV80eCkPSmfBT/PldOgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
	b=M47XVNnQS1xqXkVAVQMXNi40rOrN/nDx9XoF7uqo7v5A45W+sPlfBPICbqDBx4y7Xbar
	 U+DrmWB6S8jPnbCv075xAtfg1bFzeewpSFGzo7/teyUNTcKFnudhk2KAMwfazgGv4Wx7c
	 GwV1xIHhLILut0CxpxOULU/+2jq/P82WQdPlqugfRBcft5s1dZjOYv45IXnvO+aqEGh+q
	 zC3MXK88YNfsNPo/cEa7WZPGHztzDwWJJ3NfpebPIjh1X1b/yVjIjqlAXnq9cdxPjw7jy
	 3+3BV5L2lFf7ddh4lzpICn/U3yDhjX5ul3BTxQjkPrPcB6rvJArnQV7tGdwhnQRdZuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXdTgvU;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6615C606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6615C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXdTgvU
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1466460a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653134; x=1797257934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=fpXdTgvU+d5ccs7BYjLlT6uvnW0KwtR7QsSf7zN/s3BdAxAEQjvGgXzklDM7zTwXzY
         BZJy5mK7FYJBwhYeHXC2N6mZZ8dBJHuswZaFXmMXQ4evZN3179A0T8MVUB1MHEzzMXK3
         WwlYYZVGSj1RmbIlWnZf6jE4yQnk89TBhG6d8QEcuzYvnqiK4ccfrf9Q1fomwyLljheC
         zFgnifuZ054RCf/yE+0ZqtGTk35lnd23gGYkV0fmHbHVJOjK5E6my58ICiQsN7QM/xh9
         9+RkW0wAjPuhnvNLBiK7vYOr7A59MTrUO3ktA49fYiR4hsPiaM5c9wpVCI6jemzRFBNc
         UTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653134; x=1797257934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=UwMTzMNtwoVPfgj/IZx4AvbrWhxBVEyVy4zCT0NHPaied5X4V31jBLmgthwNNVQb5U
         dlIi6k5+jjxXhbXEXuLaCtv/KYPRtN1cc9+jJMaKMrETAUIa2oC/1FqKkZ8Jg+JiRCUP
         gtK+iRffkLkIQ071awZ68m8C9NL8cqC7lMbLP3URAH9yF76ABb1iawB8nijr5NMJkZV5
         NPR1rNRlcmTyYaiGzf4PcL3TcdrmAC+3pn7h/4QGVk9eZuS6tm4bf7XOt+OfU2T3aeZi
         48GM3jh+lGVmr/vKBw/motwDFH5ib0GuGc43lYvtBktkWcOv7OfklQT2wEkkRr7HG5cX
         6cAw==
X-Gm-Message-State: APuU4Z+1jguh+DZpdqEHyM86vBfx2Mqlz15qQClyObGziRXFUjWJk+EO
	izUUuM2JmR0mIF4XL1dem6ExrGJYdM07lBrhigr3mXrofis0AAIA1rJ0
X-Gm-Gg: AZFdTZer1zwi1R0TvF7Z08Wj2l6Ku895/Pisj5WLf01ZXADXbHyrYlqPaBOE11VQ96Y
	lbw6njMGu+FVH7zQRNfx3lGS4uSKPgKPENBGA5tFOV+lGfy/jvXlpTCu7W/nRda4oNhc2PDqJgU
	iRQWePmsJj9LcW4hWYLUhIQMeP5eBVJwMX+MJVhNYg5hiBN7OWullysOTtQaCTiLnZAENjT/YQ8
	6Btou12t+8JCB3DSxlNl/lZJ5yVHjpGr37HTTlw1niHj3GOV82GQNJEOjHIlhWNiNLNiFb/F1bi
	RBYDq5bWeuUfOW5H/fwQGxhSrqjNObja0kzcwJrzXWF76kQdj4c0rrCXFb3OeRqYML01NSCmqM7
	IIk980PKPmbIv9ZHMjiJJcRULxJ0uRVlM3VgBAqMuXQ4FUmqWS0NszNq/gz5sYHuQEPKJZ//2uH
	bKLn5IlVAXfZmTx4eSPzFRGsdjvMGXzZbJxPFHeFKXjiMQLHDTuT17cuwPv+aF6IR4Rm7NTgEvq
	a9qXbtslwuTnd5Q8lPfIl4ZXmVnL/8fzyR9EsoHoeW5bYdPrUq/uCYqV7/ANWJ6AlwYVFDvSVwn
	ZlHorSIaSzwC
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr10394244637.25.1796653133557;
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5085334a12.26.2026.12.07.06.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: lorenzo@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Tue,  8 Dec 2026 00:18:43 +1000
Message-ID: <20261207141843.99971-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axazK1i6rGKqvSIs@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-4-gilroyscott1970@gmail.com> <axazK1i6rGKqvSIs@lore-desk>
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

Hi Lorenzo,

Thanks for the review.

> why do you need to use __airoha_npu_send_msg() here? I do not think you are
> waiting for a reply. I think you can just use airoha_npu_send_msg(). Am I
> missiing something?

airoha_npu_ppe_stats_setup() does use the reply: right after the send it
does devm_ioremap() of ppe_data->stats_info.npu_stats_addr, and that
address is filled in by the NPU in its response. With
airoha_npu_send_msg() the reply is not copied back, so npu_stats_addr
would stay 0 and we would ioremap address 0. It is the only SET caller
that reads the response, so I kept it on __airoha_npu_send_msg() and
left airoha_npu_send_msg() without a copy-back for all the others.

> can you just move it in the for loop above? Maybe you need to move even
> dma_set_mask_and_coherent() but I guess that's fine.

Sure, will do in v2: dma_set_mask_and_coherent() moves before the first
cores loop and the mailbox buffer is allocated there. The DMA pool is
already attached at that point (airoha_npu_reserve_mem_region() runs
before it), so the buffers still come from the pool.

I will wait for the other reviews before sending v2.

Regards,
Chris
