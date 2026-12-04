Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348864;
	b=k/LnsjH7MJunLqD+ttnH5lDL6i9jxj1ocblfjlP1GgZwM2ijiEUdivahGLvb/HPnkjQC
	 E9sOzt9/U6rVrB6SPyHAZIrsoB1Jpah3A3ZWRscnvXwNYZapMjM/GxgC78GCofCeVx+El
	 yO/NIlKbyCsCccwGMRY8qoFisyNR3IZ60698ad/la1yEtIzlPLM7101oyb/9T6AzgrOsi
	 tLwKkQyZ0LnZdGT5LocKEnQqxyx+asv26RQPFwUUnvsMXjK2DbRfkll2zraLivjdP55HV
	 6wUSr5j3d3teWAdlmMgxQoO5OoBEie44RkQ4UcJI7eZz3k/HEGndzGhP4COjuCihbXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
	b=pNSMORFui9XQ7fhG9CzS0qSWFAO9eTsPV82lNz7hBmgcmRkgxZOivNwUeODseY7YYOIT
	 4u9/OvtHcmOriw8Ui38dEmUl/rUm3IcdP4CljjSIAuna0K6htUwPGB0GN40DI9vldZx1Y
	 vxodZYwVvrRFiOntBwot1GaXB61wEf2EirliorbYKCao70qx0kGF8pHVLPMDRS/pqSmJ9
	 9E2SIkuqHMJ9qqxMr2Z2gtj1s0kBy00f4gV20PMcZGIbVbEb8dKbOf4pAhIXYsbEyAOTV
	 6A2K3uEKvXy8VzEgrzuzi7SAwRq886glkJ7B47BEsEDWgJ0+4OfFKbit5Sa3p7DgbTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B775606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 01:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B775606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qH6X7AYk
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ca6405c20so34313821cf.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 17:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348863; x=1796953663; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=qH6X7AYkzTfK7EOEljvmRCy6qMP6xL9Y4od0x1V5ja1XbH+21JiYvw7O7gbOq5Lif8
         HT9bal/fKvih6ZJX5vUcd5TpIxfyjcr0a6hDmnxNMZByyy6wQcW/SzAuU4dQfqQzEia0
         XENGQRkifGSsvIBFQrwYYWKnQZpfk8GMe4UwOQFumeZvYDbNTYljGcecBHKq70oVhond
         QKhki1NqEqGvmtxW6K25rT8vSAm4dlIoD/0GjUX/7qWACwHq6v345Zpc+lmqkuxQP77k
         1m9FlREkyhpXiPRTtTP7WO3MY4fEjpVGWjF6U0RDXKF2jRBt2N2o6tMik1ojsLbW8EtF
         pomA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348863; x=1796953663;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FxadgiZ635fl9N9cZDmDTrXvqbapzxuu33Kqzstys7k=;
        b=StSK/0VwKFJ+laIvlGs9G26C+vwOIJGK01TZ0ywYhnJyLViIlddIYZM0qbKrOFMh4h
         aErlOwOxMcysieyCv3yDNCOLbh8nn9HGEqcYWeZARE60WUlMY1Adwvyw5UgLr+gn4a3C
         iQ8YhO0Gj1cVSIsmpRNtmJlPrphd/qpD3xTCweRdajBzjgWnqN6onUWa58VfTvqwChkM
         A2jQ+q8tf+XNuaPpKsl/or7S01vBrNNHYxcNIDpP7bXlu13w1HUjy37F0JkXYJOPmpiz
         8gr43f5/YvxF9kLj4/CoNfVr3BoWKkMlTmlm4/rUtLkjCvSJUJqpMFEE2O1Wzxak23f4
         ixUA==
X-Forwarded-Encrypted: i=1; AL+hErFqSF8tPlsem9UiHz0MU4m4/ni47Kdw+WdKppO8i7pL/s9wkVsi1poDn92yLZHMAenn8pWt3Ws=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R1MKlMPL3kQnqZABEzSrtKaPyTtTYOUhuxGuHkbA4Dkpuf72y
	TyrVoNptayJRgrAlYszo4m6NjSGU5gIco0nVw66fIgStDuTGFkvS1h60TgqxqbVMSVC9c1+o16u
	jsf1eihMM2w==
X-Received: from qtcpa22-n1.prod.google.com ([2002:a05:622a:e2d6:10b0:536:52e6:fd86])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1e18:b0:55b:8787:dc2e
 with SMTP id d75a77b69052e-55e38d7e896mr7068521cf.33.1796348862944; Thu, 03
 Dec 2026 17:47:42 -0800 (PST)
Date: Thu, 03 Dec 2026 20:47:42 -0500
In-Reply-To: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail.com>
Message-ID: <willemb.116a9b9179e16@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: ipa: add Qualcomm SC8180X (IPA v4.1) support
From: willemb@google.com
To: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alex Elder <elder@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Robert Ijtsma <robertijtsma@gmail.com>, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Robert Ijtsma via B4 Relay wrote:
> Add Devicetree binding documentation, IPA v4.1 register definitions, and
> SC8180X configuration data for the Qualcomm IP Accelerator v4.1 present
> on the SC8180X SoC.

> Register layouts, resource group limits, and shared/IMEM regions were
> cross-referenced against the downstream Qualcomm msm-4.14 poipu/sm8150
> IPA v4.1 driver and SC8180X devicetree definitions. The corresponding
> sc8180x.dtsi node will be submitted separately via the Qualcomm SoC
> tree.

> Tested end-to-end on Microsoft Surface Pro X SQ2 (SC8180X) with the
> integrated Snapdragon X24 LTE modem over rmnet_ipa0 (QMAP / MAPv4).

> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Changes in v2:
> - Drop deprecated imem_addr/imem_size from SC8180X ipa_mem_data so the
>    IPA IMEM slice is obtained from devicetree (Konrad Dybcio).
> - Omit v4.2+ SSPND_PA_NO_START_STATE and v4.2-only SSPND_PA_NO_BQ_STATE
>    from ipa_regs_v4_1 IPA_TX_CFG field masks.
> - Set IPA_ENDPOINT_AP_COMMAND_TX .tre_count = 256 to match .event_count,
>    omit unreferenced modem endpoints (MODEM_COMMAND_TX and MODEM_LAN_RX),
>    index ipa_resource_src/dst using IPA_RESOURCE_TYPE_* and
>    IPA_RSRC_GROUP_* enums, and express .backward_compat with BIT(BCR_*)
>    flags.
> - Pick up Krzysztof Kozlowski's Reviewed-by on patch 1/3.
> - Link to v1:  
> https://patch.msgid.link/20261125-qcom-ipa-sc8180x-v1-0-48a889acbe6b@gmail.com

IPA maintainers PTAL
