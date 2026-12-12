Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079775;
	b=GbPlutdczZzUfrG/+rePT541Jfu56tfmvfzQowrzKxkSyyR306//h0qoZp6CaDtK/b7K
	 WpPQ7H5kxZjb/AN4Zml140BnuY5ecMRKuw+HcjNms2bhmNm7DkZihYk6dN/8MxjFiRp7j
	 A87ubWZs5O9onznGm3oenuEX4/6SSLXfV0/6ZJH8YqlELQgmHv87Kxbc65TkgKCqrzuh0
	 eybtiDMc7/dzYDQyaqSbnMMHkJ4u0e04sjU9bvOYj+c/h9E/67+eyhgTclOIkmWF9uOVn
	 tFZp2E5pkVH3C0o0Q2mjmZW/0w52DTI6SKvE4pTkTE5mPMEO76Ev/Xe04Ro9X8ym5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
	b=Udg212gfi/p9Eftc9om+kTGcTCba/aYjdhaPm0X86wjoQCet7knWdBLLeQgELrq9IKBm
	 GJyC6OB4OwqRyTfNPh0aicUjfpQ3Tur5j9/9BGfS9HXEzl+VZqje1eIE2s0ic9UULza2U
	 /Z9v17U6f6JyVWzQg4p0I9W/U8QYkHZI/oiHQzTj10gP8QLj8O1WsWb5QX35UqOeKzQYH
	 z4+4U6X1IJ3qJMmQ4c6qaeYO2OdgLYe4ttv7xII7dnIyWxiEcy1FJVnwjmie+Q3Jh7ANL
	 JVjehbGnZQaSsQOZuEJVJyuV3K4ItDESqjx/M1GmZKshe9gXE/org8bgE0xEzo0KZTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RV69PXR;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB59D606A68D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 12:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB59D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RV69PXR
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55ee895fc8so51101766b.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 04:49:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079773; x=1797684573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
        b=0RV69PXRKIMzUBU0FMQoDyME4oSoFuFEPCKlfHnVxm4ktqbYis09kBS6lebUlUIDqm
         yKTLZxW8Q9gCv8gLKYiy+/IMfybCrNOa7mt+7+puNCa91XaWzhy9rVKRWHQD9NvKqIVl
         ieDIw+d8t4pSI1zRbN4v17VFAEQPxgdAj80fVvF7q/WPc+OKgmJG5KixSNcksLlSoVji
         9wU6mAbkZdVC8X6JX+LSRtVoLlqLGgXHHZhw8kbRES1acRvYpnaNZDTsfkVOAB+D+twy
         HvngKaw+pKNfAxzkfv3LsXBW+/lCH0Fcuh2MHwj66T5e6VGem15h4RlpA4ZWu9WdyOt6
         gfeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079773; x=1797684573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I4PhptZfklTsQzzfyQzkWv1WDArl/+gs3cLPBuFVSU=;
        b=IgmogTk3xb7BnOhljuScoPerEvJxNuKMx0o3WiZOrFEB5kSbk3EnKud1ZqkQUtnsZI
         ABOKZDlGBXaLC4+dI3mF3VmwvHxWOk/6T9GwVc6/aQGstQXLe6jnutJT/2Ie8bg6Tuy8
         2H2K7xIelRu97XBSOGb8a/C6z5SXOe6Iz8lCa3fUSp+jhx1fSP1DwFmQvwzgbbIKS3AG
         CkagFQykCN2OGhCTtKdAqdspcHRDhgrUwBujBDGw8XOUeDNzE3kMEUqNjWDbbKn9BtHH
         EQ8hYkCDCGY2DxFW8qf3sjLqKE3Rw1gb9MvV+HV3qvZM1BldVvQdBMkJS5bjwRKAtRK4
         eKzg==
X-Gm-Message-State: AB4q+uE7WLru3MleR/TMSP9PDgUsHwRejdr9qxJAeQStTjJ1K8Tcgj1g
	gJEs88EY2pnm2tZ8A/LFLqqtixPcAfV3kCscos5cDC+sRCM1pPaBQ+gG
X-Gm-Gg: AZFdTZeBVvhzZw+yTzJybNktU1mY1j43GfLC+7tWDKxcVQOvxl9YeLwmRG4AuXdjY2s
	NDtNFzOU+ONaFR2XkMYbVFZJ/t54qdPndZxyt/+G5Ov0Okj3lw5LUsgXjK4jP4V3SKdA1Fvj1IZ
	7oOfZBH8Me2J2M0zWfUcQGfwDa+NZsuFnZF+vNSSqb533Ttj7At16b9DJUi3FnD5o8GvsiXntzB
	TM8HEzRJlJ5h72OpPl6RBetHUJBDdLkEszKxluiBmalBCa6RZPrRIyntvnfYboNy5YEX6FZGEoI
	GovMb9XQAMcYOu6JlQ5WXqGtuStQ9aziKCYNEpmGdgi2MN9Af8QJ1/sWPTNfd08Z4vRyDEw6XFR
	x2jCh59qz1JXDJH63ZAmP0DB94weyop4wew5xQNnh/jssCyp2azi28cmZeKY52elxZ8lGqymeVo
	rHGJeANV0MH3NVvCeJvMg7puOZcarf8jAl6YUiEo4oNv8ocItmwMRO19+lYu/vGTYYT6HjO6fB0
	3X381wglCACatBILS2j1t/NWrFPbW2VHVDCXnoZnrzko+X4d6Nm3KBjogQGM6z0EtwguJq/NP38
	M0M9zcaD5/oZh369yPBUZOgt5l0=
X-Received: by 2002:a17:907:3d92:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c55f384aaa2mr56917066b.19.1797079773036;
        Sat, 12 Dec 2026 04:49:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950064sm194601366b.27.2026.12.12.04.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:32 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH net-next v3 2/2] net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver
Date: Sat, 12 Dec 2026 13:49:30 +0100
Message-ID: <20261212124931.1492703-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-260479@kernel.org>
References: <20261209080642.24787-1-wafgo01@gmail.com> <20261209080642.24787-3-wafgo01@gmail.com> <sashiko-outbox-260479@kernel.org>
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

Thanks, I took all 7 points for v4:

- sysport_dma_stop() returns -ETIMEDOUT. If the DMA does not stop, open
  and stop do not free the rings and leak them. hw_init() and probe
  return the error.
- RX: if no new buffer can be allocated, the old buffer is posted again
  with sysport_rx_post(), so the descriptor status is cleared.
- RDMA_PINDEX is read with readl(), dma_rmb() is gone.
- sysport_umac_reset() masks CMD_SW_RESET and reads UMAC_CMD back before
  the delay. The TOPCTRL flush is read back too.
- sysport_stop() calls netif_tx_disable() after napi_disable() of the TX
  NAPI, and probe stops the queue before register_netdev().
- The stats use u64_stats_t.
- Kconfig help names the SYSTEMPORT driver.

Wadim
