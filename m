Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946578;
	b=mDWYvUUZzmGZRM7WO72qJT54e7kQMw2ZBKYIJyzgV+ogHTDcatYDV7VfFa3UGVStg0OT
	 gUaM+5R7t7sOZMVVgBgmkGoKV5R23N2DmXuA6hX4vYdZHAOKSrL5t9i5lV9T+y9rWIHy1
	 JMEPW8HAY0H0shV73JjeTsgfNckYNULAE3DmWKFfhvlIaTxdfXuFLec+x39o7/oW85sKv
	 gYqiDLgWaImrFSFNbXjN9UDiNTbWHWx+hzU8vsEYLx7TlPHxkADBuvZYE45koV2wL5DDl
	 pAFgTeBdSv/Bu6NJKGUNxNW2wmJbEQb5NYhTOiabMSQKoivSK9yUGsx+dB2MEUX6O+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CvJu9IuSLVAxLoTNkXDabtKSOjy0/K/UzhjkpsHXdr0=;
	b=yfFMerAjGHTK65nqIEJcjuVocW//wAI/YN6GGiMTfM8e4U9hPTdT5xxb0SGp4DxCrLpE
	 +iQ8jfO1EdWc/UZ+L74AujZeTmufGRhFMp+osRrOu72/4OZgpFvUeOwe3DGEyESh05GXh
	 x/YtJvQ+XlYv37HBT+LxrHSjbIJMRyLi3H94ZmkU+6lSXpKYYr6bxKH7qQ+rjxe0B7lHT
	 aIDXsQoD71EYkhxVJ5frKT53b/l3gWXwDiE5Iadexb3RsxJYrwkLOwtDgxALowkAKN7ce
	 zAPy0Y2pzSiUTHRj8iCyGj/IUVY3Tgo5BwNCQFqZcj4DR1I3knxSMo8qxXaBjosu52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Qy4EPeLA;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B72606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B72606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=Qy4EPeLA
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8650c6922d4so358257a34.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 05:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1797946575; x=1798551375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CvJu9IuSLVAxLoTNkXDabtKSOjy0/K/UzhjkpsHXdr0=;
        b=Qy4EPeLAZTHyRifZwnoRGbF+6OYRTO08pE5Y72Dy0dfdJlwwDfEsFoAC3EXVf6aq+r
         j7XoJAVDvYVTO/580sK911PLUILccpDYgAd9XBxu6zJDCSX19Ma6Ct/rw7BOQ1vsRPB7
         aCmH12kWxZKJ6CaJPR277N0DfKBh+DuyJEohI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946575; x=1798551375;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CvJu9IuSLVAxLoTNkXDabtKSOjy0/K/UzhjkpsHXdr0=;
        b=fpecwSsjDD+Ty2eOUksyndIyGmHrha3/yzj3GM4RDSa64KGexcMvwaI6eiuP9Cbu6U
         rtGnXT/5ScntumO7w+C6jhJBVucuaHWosKRnANkS559BxslGseZ04qG2/NT0sEp19kHO
         Vy2VmQztVZ4KaL++gCf2N8p6ZM5EojswXoRbMj+aV7i1IPOLvOr7k4x8Q79F4/RlRjsU
         ke24h3cZavVANNYFe3sNL7jDuU2VpfWyWblOM+18+nsLN5bpb6/gY8bzg68hAZazqGdt
         3b/1FECx72tPvWKMk2KaUmhHJlV6Ia9GpkzsktVAeZsfA7muf5RCnEKciyXZqg1DfB4T
         Q5GA==
X-Forwarded-Encrypted: i=1; AL+hErGxIV2Eyf78KF9Wq9e+302v2fOg86OhHKDNQ4/ZVEhRJjYPqXfC8PjAIvXQBCk36DlGD4U5KfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEKiTctnULAQEYwFKsjKsdny9CSTmtz1UsIRqOUmy6sKG/mmP3
	vy+t0hHwGXicP/unMmiHdu3RF0JJwn6ufpjRqHNALQ0yYr3kUGtL/FekSSF8gnMQitMGyASzVOS
	MeAHegw==
X-Gm-Gg: AZFdTZdrzRmP6Fb1mAi8zq2spna1wsnAGUuwiI4Kjb7297aGzvzyBRo8Xgzn8Njx04W
	GIXE1xoccuruxr3Txzn/VvNl2XvpGijOisqqg/Tgq85IT7+UjnPrlKVe3dg+Uga1AC3SS+qOZ/t
	VBMdwSWIjjxFS9qA2rNbYSE+g1fc5Y73vJk1F0pOyKnTdVJtqbNbpQVOI9mO50nNG0ujmjZqGub
	+AUsPnV46eDkmoI8vd1Rq+rsQsHD3H3vNRqOGM0m4X5GL58WBLz3Z7lmrNR8V6rkiH1v0iqsrgs
	J7P27+QngkqOOsua1+a2ue9FtRJU76Ww8eUYUev4B+9GKy4Q6k4+bLnmpjwBsclyFao8h9lsKah
	O7yKAziJyLLsp/P+WGvVx4i0QIf9pcJKk+XLd5o5t8sGFF1jIjllemKoAwMbaIv2QMTeOcYsY+Z
	OK2aqip2ybQSAd45jDujmKClsscIau2/nnY0X6mJfOXJUsTfIuivpfqXOeQGQBEaTFnNARBfpcA
	3N8wdW+7JfinpKuT0u8Fl+4+Tko4XNn2FidxAImTtuQMjImBN1RrRJGlGX04IRYljE+Qk1jBzP5
	5eY2p32dS53YAcpnj7axAgYoqTr/DgPH/X2gofD3qdc96FdV
X-Received: by 2002:a05:6830:2316:b0:863:588:fd47 with SMTP id 46e09a7af769-86684039ef3mr1599288a34.16.1797946575246;
        Tue, 22 Dec 2026 05:36:15 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.googlemail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm11571529a34.20.2026.12.22.05.36.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 05:36:14 -0800 (PST)
Message-ID: <c7250d0d-3867-4677-aa60-ca47ddfbf0cd@ieee.org>
Date: Tue, 22 Dec 2026 07:36:12 -0600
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
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
To: deebumg <d0b34y@gmail.com>, elder@kernel.org, netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, stable@vger.kernel.org
References: <20261222085857.14297-1-d0b34y@gmail.com>
Content-Language: en-US
From: Alex Elder <elder@ieee.org>
In-Reply-To: <20261222085857.14297-1-d0b34y@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 2:58 AM, deebumg wrote:
> ipa_hardware_config_qsb() builds the QSB_MAX_READS value from the QMB 0
> and QMB 1 limits. When there are two QSB masters, the QMB 1 limit is
> assigned with = and overwrites the QMB 0 fields, so the QMB 0 limits are
> always programmed as 0.
> 
> Use |= to combine the fields, as was done before the commit below.
> 
> The bug was found while reviewing output of a static analysis tool.
> An AI assistant was used to verify the bug and format the report.
> 
> Fixes: 62b9c009a862 ("net: ipa: define some more IPA register fields")
> Cc: stable@vger.kernel.org
> Signed-off-by: deebumg <d0b34y@gmail.com>

Do you have no other (Western) name?  The e-mail "d0b34y"
and the name "deebumg" aren't really similar and neither really
identifies who you are.

Otherwise, yes, I agree that this is indeed a bug, which was
introduced by commit 62b9c009a862.

Reviewed-by: Alex Elder <elder@riscstar.com>

> ---
>   I go by deebumg publicly: https://github.com/deebumg
>   drivers/net/ipa/ipa_main.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 14ac2d2faf7c..bf51f17bab86 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c
> @@ -317,7 +317,7 @@ ipa_hardware_config_qsb(struct ipa *ipa, const struct ipa_data *data)
>   		val |= reg_encode(reg, GEN_QMB_0_MAX_READS_BEATS,
>   				  data0->max_reads_beats);
>   	if (data->qsb_count > 1) {
> -		val = reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
> +		val |= reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
>   		if (ipa->version >= IPA_VERSION_4_0)
>   			val |= reg_encode(reg, GEN_QMB_1_MAX_READS_BEATS,
>   					  data1->max_reads_beats);

