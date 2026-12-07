Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641710;
	b=1KUD2yWqVediIC2L4UxDhXykm/FINBG1VeoZKDDXRJmuTEY6iTrCGl2BFhMCFUAe85li
	 +5mRFGuJU4xPWc6LheaeYJV2l/5Rq4LEmZlljLL9PD9kpRttcXMao/WK6BuGRISN2v10j
	 FA5dxFFbg5aIrmqI33TSy+SsuTbxz19LUn8+2eeAgVtHF+RdpEicxESR0hOcak1mYy/OK
	 hL34yZRxVZfxxk6vNSCUeAHJ6VLPgplIA75zMHUR8iu1NuXTp07SpQOtzOqcsTnTiXFJ0
	 29uYfxKZQP3RwrUiBHQUC5eJr2FWkFGHh1/3zQ/pjForDacUPk4DNsj8PG5yRvrGsdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641710;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=q3MteK9RWE3zutBvDcMv8dz664gBY8YhIVTWoqNdtXk=;
	b=GGIhWM+aIg/u5Wcqzr7dOVPOyAwpzCn65OR5e9PhxVK/DCCi8p/WCDqA09j5L967lgpT
	 1naqK5Jyj8drSh+EalR4aKpm+YXlwfRWjSWRdp5ZTYeobLVbRh4NZP4BE8heNHaNlCnWs
	 9B99x4wTVmPMm0ZRO4kXHgN8FWpDFIfN0rDCxpPydhS+0BuDExeOiteqQ6gQeyr77O8iN
	 ei08MxBoI+EVE44sFTRGz3xOhgqAhlQRzNlNITXloopJM+ZvTOoOm3LTC+bIzcQuf912g
	 P7aHUxfdyUQC5c9HRKMU/3qQ0suRr6UxCiOZYq8JKD62QzxAEWasT5WL6wFttIZPpkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRtb5w5e;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="K8/ClAdg";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6D7606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB6D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRtb5w5e;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=K8/ClAdg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796641708;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q3MteK9RWE3zutBvDcMv8dz664gBY8YhIVTWoqNdtXk=;
	b=eRtb5w5eOhWOyaZ0LlMCbVU46sCjnwvXKJQpGUpTMyFgjAa3B2043YxKWcANEKMP35+ghU
	jOJ/DVaHkn0CYyPUUcT0ddl2Rekdvt9P5dRZL2CR4c6O+wf5I4V56t4dh1cvgPm3PHHtsz
	Ev/c/Fe+HtbXop8f0EtZ+iQw7wS/LYA=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-cxaAcLhQPVqKf0-PjbFRRQ-1; Mon, 7 Dec 2026 11:08:26 +0000
X-MC-Unique: cxaAcLhQPVqKf0-PjbFRRQ-1
X-Mimecast-MFC-AGG-ID: cxaAcLhQPVqKf0-PjbFRRQ_1796641705
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so22033365e9.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 03:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796641705; x=1797246505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3MteK9RWE3zutBvDcMv8dz664gBY8YhIVTWoqNdtXk=;
        b=K8/ClAdgS5kwHOqvnFPPgN/uxpKWaHtjMKXQL0dmXPOj51RDipfvAWkswGyQ2tZdm3
         O2ovpY0hhoDIEbfotiLFnKszk7DN/9tiz02yTO63ptKuuBjuVJ8/VGo9bumxvdvOY1Z3
         WLZ/D4tFBO/C8wEYnRn+QRcY1VZP/G9T4oD9WTnlH7MJyTpMuATOnscfJy/sp9ZwPiCU
         FIVSfAqSZzUvhrU7pEs4LcuiPIpOqxSf0payrXfddugwaNk0fyKqA+0XJ6HAZKsuWUvu
         UK/GrWRwN3heRncyfTjbQK/S02qt3W/wt/WDWXAUDv+18qr+jEn4eugsf//PLu6NYY6w
         9DyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641705; x=1797246505;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3MteK9RWE3zutBvDcMv8dz664gBY8YhIVTWoqNdtXk=;
        b=FRGT/+/etsvI84wU44r24Uo5/t7GfBtgoIh3m3Ebf0a3ay9uKYoHCMBcL/rRXnKaLV
         IM6S7G3enAPH4dHXaJdajduZ1Wu5kWNNTcyIOfXom+XhqELvjwol7KosIO29MM5O4vU8
         HxzrKSJ8cr74jeXY8YBsF4okfZhXBlODH1RDsdTQW+rZqyn8vZBkp3PVYfhlKdH7uTNv
         9Yef2jwId5Wan0fALCfoyiJO4Hbt06bpn/+dZ4oIzWbGG3vdCwM067l7NYQdpiqlJX4A
         yc169cYAZsh4/0EG2BiqOBvrXtchB58PnPE9TG17ke+CSYtdxwbcYQOlVOOd3gA5XJbc
         ERGA==
X-Forwarded-Encrypted: i=1; AL+hErE0R5atL67HG10HuZbI8SF0O5wi5AJAuUJUUDKjt4vcMCtr6L9KyO1VEuLJQQHhiWVqlacaSx8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z4nmmneHY96DsqviyUFzKZX61DydCkUaf1pYKO6yJnKU22lly
	6B3rGae5rXnn+UTuk0KVCrhJC+LLjJKRS6gmgHWPngAc5VFRGD+P0yJ9ZbVtwlHgKH3Hi0KeHYB
	Rwsaxsj7O8nZfxVV6wR4ngwv7CuDc30pPZ7DTl0UU/Go8STkXpY6n2+JubA==
X-Gm-Gg: AZFdTZd4ToTkTW0ELgsb1rODP5o2G3v1Qh5v+2q7pTexbhKTyYGy+NqymRXVz6PSkn3
	nOu957BxCfbhRWb8DaOABtmtSjL3xZVcpjQtsgCBH+kIDLpyiMiqs8poORCK13WBqK5F723wJFy
	Cnsz5cjkHk/vxzS6fFY+wrMWOUP2wxBuz3eqz7OBzYLadyF8h9mhTee+PcHzAoWW6TpGN9ezMlZ
	hfpxvkaYOXgokZ7nZnz1BbIvbDSe6y5aaJN9ToINRX3ZG9+TeYr65Rboc2bhqnBbOymRClDkXFm
	vFniYThdmwL264yFerWVsQE5lgPuCJNi9Q+HYlbevFfU/Tq2k53FjbV/jDefnlWRVmswOlCYmbP
	DeeYvC3KnalddoGkc914HPU3wnDKFNz3HUBOGZi7nd/Op6mphJwUBZL6ieKCYcXTGK1FAHdnZTP
	lUH0/Svkuk2bUWpjC8zt7DKt4+RdPDZhPxH/DUeHM1bVQ=
X-Received: by 2002:a05:600c:c0ca:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bbeb8f585amr142239665e9.29.1796641705504;
        Mon, 07 Dec 2026 03:08:25 -0800 (PST)
X-Received: by 2002:a05:600c:c0ca:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bbeb8f585amr142239145e9.29.1796641705060;
        Mon, 07 Dec 2026 03:08:25 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm538033145e9.1.2026.12.07.03.08.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:08:24 -0800 (PST)
Message-ID: <b2aabf25-dd96-4bca-ac6e-c293cfbe07c4@redhat.com>
Date: Mon, 7 Dec 2026 12:08:23 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: qcom/emac: only disable the clocks that probe
 enabled
To: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
 "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
Cc: Timur Tabi <timur@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Timur Tabi <timur@codeaurora.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
References: <20261129-s2p-v09-v1-1-6b488c52f34e@mbzuai.ac.ae>
 <179593764092.3305.9171344435636509835@kernel.org>
 <89B417F3-BA30-42CC-8D8D-152931ED9E2C@mbzuai.ac.ae>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <89B417F3-BA30-42CC-8D8D-152931ED9E2C@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 19:29, Arina Kharlamova wrote:
> One more note: this patch conflicts with "net: emac: Unmap emac phy base
> address and digital block" from Wanhui Fu [1], which adds a label at the
> same place in the probe error path. I will rebase on top of it once it
> is applied.
> 
> [1] https://lore.kernel.org/all/20261126154607.4112077-1-fuwh1120@163.com/
Such patch has been applied. As you noted this one now conflicts. Please
rebase and re-submit. Also please note this net-next material, as per
Linus guidance.

/P
