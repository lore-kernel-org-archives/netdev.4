Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942333;
	b=CjuCPVt9rpnT5zundzCgJwW/ClVRiu/bBh1MPdzvCXjhVaTRV7QyWoOIXUkjpqdz8Qvy
	 oUh6PtqB4btsgXZ0nGn897vWHgIYI4kkvIbj3tXZK4s1QmGjDsEIJCK7FcMGC2Sxqz7MG
	 eKElfHELqN8G+Q8FWXeGIveY31DXOFZCP/wGqGnFuruWqgGKqHR+0F9MZsaWnDi8rSmsO
	 /dNsQ74NpIDM7+/hclJq68I+6Hga23Yhm45JNFNXG0emx8//UwcU1H9KuvPlVgbb/YhAO
	 P9tMmEwVCGpgXpJCH2QEopWM+ddL5TFz8MZ/Tl1omHR6yi6RG6vZYVzF+a8kyegIqvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942333;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
	b=Yv5fI3Ls2Sr8ISAIHtp6rtpuULm8ITxJO4WW9VzmkDXkEM1bjRe+OA0BPNNSA2nQwXfE
	 dB5LdYQoFWd7XwCoSdcwcsHrPfAE5fxhzQXp4ulvkAOy+Rb2qcn+4GI9vDsk0DwJ3kHXj
	 9YpRmG0v4Y5EENHTPKBne6BWYXk3vcoT88EwjAu438tgIBlCdlPBIPECIt28aiBQhkeSl
	 N/StMKv2702eqFmhRdTElatc1RS0xtztU7shfvf0hqo5ecnP+NQkgW+EzcFLDxrSswph1
	 93jaixg/Z/Zxv2ZfG47hrojLG3K/zHR0PUjbmmiZQFOt9/6GfPHNFiscb/3nFKmj9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hZ0AonIX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F9TeznWj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913EA60A2601
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 913EA60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hZ0AonIX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=F9TeznWj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797942331;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
	b=hZ0AonIXxsR/uRyhQOu5JtVNZWAhNXV+llHSk12Y7OlQVSEg63nlq20gv4EIZ7ooioan1k
	RmalSdO2Ue9y+k/xRys26lo6xVR1PjWTaC7UwBRQb8pO6GmZCDOPiSmYOVuqS0K5+F0IpT
	ODogiW3HOgFMSNYdBuse1nM5szJkt5o=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-KlXgzFE9MeqOG1PvOvvzOw-1; Tue, 22 Dec 2026 12:25:30 +0000
X-MC-Unique: KlXgzFE9MeqOG1PvOvvzOw-1
X-Mimecast-MFC-AGG-ID: KlXgzFE9MeqOG1PvOvvzOw_1797942329
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so3181775e9.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797942329; x=1798547129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
        b=F9TeznWjPCnRHusTVn0HSJpG0BiPIWueuZvDQiMlO6pKjaedDyKB3uD1v1NxNlIooj
         TYnL5a1qEnCZNg5NAbod3W66eUA3CVlsp0vECBJd/D+fI1CrXEiCjkZaG6N2wyY9Ej80
         tY7GMb+eoZ5UEsBMKrhs6rUBpKAXEdysgHACzfw8wes+6IqVp1QG+QcTkTmRtedyK5tn
         aou5gyV6hgJTBCl9hFl7/X40llOqjbvTW2jSggP3RYQkZyNVzfiog31ZUP23hsMsahZj
         QLdWRnus7KjtAmNYt+Wdhd95OJkgsudMLIjqhT4t0dhn0Ku+iW5u7TjMJB6cGUPMlnOH
         R/YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942329; x=1798547129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3HVTaQPdPQLSHPfvE9P2B6pCrU7JwpFX9pKnPSEGuw=;
        b=gH4KSXB39jwHMiH64nslx4erNGS1gEx2Ftu4Vznge0cy/Dct59cnJlS1k29AgqeoEx
         QsBw54zhFjCIn+5aOvbot6t+l3Ql5c4fN+I8IKhR5eruE9PSiHIiBGvvp6km9Y7bZvuJ
         o2FVtQ0bj03liv2h1HNMR3gA1K5jCdub40gaIAMleJFrZXgblMKCmvX3YfRHHb/dz/l1
         jGgIvlDGiqIfp5Ct1uUcq3htYrBQ8h62Wmyhb8MVux2gd50Vd4ynbiHRZFsgcteLTvt9
         ECXh1ku5Dbou+OVEoA2x/xbK7jsEw0zSoEIPUrsWqAclRfBnobsfjCPLcwqWApY5EZTM
         /8Eg==
X-Forwarded-Encrypted: i=1; AL+hErEY8vVottp7gP9/40pAr/Rj0fZViyvwQKrMmtswRCnzTx6dh+a6HPsPTzyu/urmYBeo77F1p54=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBLp+u1DTi1UNAJJV6lePwnl2+dJU0eoH5HWqw8T91X6+/MC59
	qZdt5NSKEFPrrs5BC8ng22O6Hz8E7VqlTTXjI4+mFYPxeFdbUvgIGfItb7MCii3pb4ibVjB0Jk6
	q/3LJSy9BCmp8LpyTAWCv9lBYvaC3VrTRYjANpkOSDOkwYyngdVM3lPj0rQ==
X-Gm-Gg: AZFdTZeO3ESBIYhxZKN95MtapyJboOghmisorfjFsNPkUitsk1UXjGVBOCNXMWoNjyV
	xaQ9Lkxl1pM4gSgjBxYeFHO0HAAlEkOKW4MV0Op9s5Hw68RyI4j6H1z3Xrp0JYqihvaY6L5mY9o
	GVKSiXstQpmiuUXZU+vT2v+daWFAjQSHLbpKRjB/Con54+jVLY5aOWWij2o9W2QsehHq5w5/L86
	1yWxOlmau/JtMo3wBh6YxW/9e/ktfZMirHrE+aade110MDmuS7kx8zXVEgklVnv3RHsUaTroa4f
	9wWXx6RweNLG5lkysPZL7mcforifroZtagogBB5W3xininqVny696e2Asm02lzwHOPHff4JYDC3
	FEtW4wu+ixGTEGSdzqRhAnO3mY20i0Ea3ACWG5EYqr3bSpgT5hQxTQUoKnC4REPQnskb9EZnt2+
	9C0Bd/LZYVUq+IDayzkqXCayUVpOg0b/nWEJp8iETNk5DWT5lBcqjd5+w=
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr33750945e9.27.1797942328814;
        Tue, 22 Dec 2026 04:25:28 -0800 (PST)
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr33750545e9.27.1797942328420;
        Tue, 22 Dec 2026 04:25:28 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm257966115e9.4.2026.12.22.04.25.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:25:27 -0800 (PST)
Message-ID: <a2f3e37b-4e89-40a5-848e-5c4bf7a19fb2@redhat.com>
Date: Tue, 22 Dec 2026 13:25:26 +0100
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
Subject: Re: [PATCH net] net: dsa: mt7530: refresh port isolation when joining
 a bridge
To: Gleb Pesin <dormancygrace@gmail.com>,
 "Chester A. Unal" <chester.a.unal@arinc9.com>,
 Daniel Golle <daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: =?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Matthias Schiffer <mschiffer@universe-factory.net>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 14:20, Gleb Pesin wrote:
> @@ -1554,10 +1553,13 @@ mt7530_port_bridge_join(struct dsa_switch *ds, int port,
>   			struct dsa_bridge bridge, bool *tx_fwd_offload,
>   			struct netlink_ext_ack *extack)
>   {
> +	struct dsa_port *dp = dsa_to_port(ds, port);
> +	struct net_device *brport = dsa_port_to_bridge_port(dp);
>   	struct mt7530_priv *priv = ds->priv;

Minor nit: respect the reverse christmas tree order above.

Likely not worth a repost, but the `net` tree is closed until Linus
will merge the pending PR...

/P
