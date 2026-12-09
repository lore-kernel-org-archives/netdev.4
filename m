Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806948;
	b=h2D5BAAvTdjJLUgJa4EqNoKktTfKWIEomqtsWXVqDi+n9RDuMD5zL5nkZlk0XyDYRsUn
	 srRyuG4rYZgSctaNdzm0zNlU2YN0YaCc+qbt35NMi+jTzMfk5dwF1QbAwSf2w+c5WZRkM
	 62xglY96FePwadU8piweyWaDkUxds4gpkbY5yp0+4R9fsCrlqV8zUEb/yCpFPpiudAJw/
	 fJaSdojjYcXKmPxy+gBTxdlsd3xyozwKZ8sRfO2yXVjDQUqJCD27S7m6NVeaXDCtFBsns
	 M9RIEyXVFAj9YiIOMpao4pYn9DIC06ohAY56+sdQ7JCMUSCblT6tT6ZKPp+X5cEXyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806948;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h4F15V0Ts8NM6Dlu1QP5LpSvt0/NF8el2R+qCUQcy2c=;
	b=ns31Do9ETqu0FHKLWKWAUaeIV0201b5vDhKBfnXiw7ndd5S8V+Z4frexjvXx4pj49kE9
	 XdPyIeGTuC5m/JYsd2AWYcekytl2Fb7jA4wi/pNjcKbbJ9oACIPZnFD+b+m4UtDK8hjI8
	 ivpSDq9OZJ68Y6C0PLk9KWesd3GJzbrZOOY2Wg61WQ8UCaSbdnKzNqd+A+lDROeQji3vw
	 X+i4Rm9kjRPY9LUkaZmJ2MWTqxE+HW4Hm/GE11SaqLgvdOUcO7eCtZI5Sccp5mGZE51EO
	 xlcVoYLUQdGOwNTQTW9UjCsyqp98NMQMBjyGpOrjoFQwUsoeh9ftcGPWTuXs8TPNOFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FzYZtH62;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h8CMHA7B;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63179606A31D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 09:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63179606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FzYZtH62;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=h8CMHA7B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796806946;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h4F15V0Ts8NM6Dlu1QP5LpSvt0/NF8el2R+qCUQcy2c=;
	b=FzYZtH62QBgcXd2G5pcv/ft8vl5rnauye3UlNDzR5nJkFU9ZgeK34rpSdHzMBLzmrfAm7P
	m7ZSWS0WTRc/ZlSjfWAOz+zzvhgm350nPwM+vAy/ru+SzlGX6aWP83ZWMbOAXIDS2IOgsv
	QxaZVE8XyVoAzCbN0tEXyd1cVDNEhxQ=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-459--qo_sBR9PW-GSk4c2f8tvA-1; Wed, 9 Dec 2026 09:02:22 +0000
X-MC-Unique: -qo_sBR9PW-GSk4c2f8tvA-1
X-Mimecast-MFC-AGG-ID: -qo_sBR9PW-GSk4c2f8tvA_1796806941
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so485667f8f.1
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 01:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796806941; x=1797411741; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4F15V0Ts8NM6Dlu1QP5LpSvt0/NF8el2R+qCUQcy2c=;
        b=h8CMHA7BIeDWMHsZIQiBeTdmms1bc+5XdZb4//SNCUBBuPNjW72PpKO67GenHLgURr
         C5I/7v81usktpzuBEOCZd3tbcDl4n2JitrYw7mKg4akT2EAm2rL7htLM2xRWVPNtI2oy
         jRIBLYEmuqiGA/Mm6LiPePpRs0WzuFKESHDyzZv6ki2+LxBUAQYcEbQ+iRTFLDc4f+e4
         5MHO7C17TO/bOczAhGuOapIfAUPyYgvdcmgTnPSB3oJEPXbeSypHUwixdGZqx80fo8w6
         /4dekjdv7sG7erPJo3who0XzodXUWA6uF9VUj2vBIrOKgqKoGf/Bi2aQ18aT2NACBGda
         wJnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806941; x=1797411741;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4F15V0Ts8NM6Dlu1QP5LpSvt0/NF8el2R+qCUQcy2c=;
        b=RvKN3F8g8OV7LaHjUnjxsc5cjXNDszgEsVKv/YtJGQPC0aMM+FallDeTGs2SEwQtmi
         vN3DS3zyalgSiMkh84xdZ0KnQ4afLQ+a0TNuAtIRGyKDNYVgtlmjikKFFsY+ZFGZRavn
         C8YAuPJvmcFyixRwAQiowgbrWNJK6aAyMaP1p2EYaoO4qX5KoJaIxikYtSkTklXIpG9a
         mnDGdiVtrsvSiJMhIGLrt3SYJIx3kwvx/uiOq2S0cBeUaCknzLHI+PYxqJKF5ardlbU6
         YZsfukFf9QlsnKxc79b8GvRq3H6vhZj9s00WbnRMOdZ8xf+2jET0PHR05sqVBWhblbe3
         HqXA==
X-Forwarded-Encrypted: i=1; AL+hErGB5QXs2bsOHYON09H1AK2oEgbTp5ZS1vrlh4B5RIsvcJeeddxgWne9/Jkq5ykJVoscaiUxZ9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8op9eP1niS6y40eqFZ7J8nYadskySfpCdy8zS8GPPMaF9BS4vp
	uACWn9Jex/rkOrpNGrpU7QyUpJI+KA/37UXwnYvGuefA/RKgg27MCQ6AY8pouFxyDJ47u3ljZSO
	BYo7SsD5N3syUH2Saaj0AuQOcT2xsdd+12DF2ECRzWqKIGPlqbgG/4iGu4XRZEchYyQ==
X-Gm-Gg: AZFdTZc19Lbe3htBbjZvUE1cLnaCNOZa3mgk3HLYR5f3Xw0wuUv+ctpcabNuBcTm3fb
	J0FLBvpz5gHhLzonscku8XmkZzES65dGkuiEUEbg/XzNsfinnLDPg5VkjqEXrA7fwK8AmMYXbbn
	BJOpJJl2BmnYAx80k+wFL5MXwbOtbOqsF2S5kA21OhmP+uKwzM+NSs/DA1obRXzNhJJBBf7QXXF
	ApizF1ddczbmqVb5RQpFRZpFJf5naOi1xENR1719NX1wwJKT7SH4AZDwlPN3a19GD5DpygWHxuB
	JxWH3Df3OtVotBoOTS+SujeZz6CNY2Ho2rMZ0mh8IvWQq57puAvAKa4vyIfQQLDSZZDcX2gwbP/
	U84bsWcR/ymd755VYOVhnxlBm3u83p5klGBLJbc5H/eR917gpdewwEpAUUCCIImiei5GVmv/g9Q
	bGpzlWGBP6v4qcOCnmq5F5wRHS7VeCXDPG19B2QHwlFmA=
X-Received: by 2002:a05:600c:4e45:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bc0ed5d7acmr36833835e9.35.1796806940724;
        Wed, 09 Dec 2026 01:02:20 -0800 (PST)
X-Received: by 2002:a05:600c:4e45:b0:4a1:efba:511 with SMTP id 5b1f17b1804b1-4bc0ed5d7acmr36832445e9.35.1796806938791;
        Wed, 09 Dec 2026 01:02:18 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d0573bsm18354065e9.13.2026.12.09.01.02.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:02:18 -0800 (PST)
Message-ID: <be1b28f2-b151-498a-85e0-ff6f82489ed6@redhat.com>
Date: Wed, 9 Dec 2026 10:02:17 +0100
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
Subject: Re: [PATCH net-next v3] tools: ynl-gen: avoid shadow local variable
 declarations
To: Simon Horman <horms@kernel.org>
Cc: =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>,
 "David S. Miller" <davem@davemloft.net>, Chuck Lever <cel@kernel.org>,
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>
References: <20261201-ynl-scope-v3-1-7a5588f05e8b@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201-ynl-scope-v3-1-7a5588f05e8b@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 15:14, Simon Horman wrote:
> Commit 099902fc66f8 ("tools: ynl-gen: avoid repetitive variables
> definitions") moved away from block-scoped to function-scoped local
> variables. However, it appears to have missed updating _multi_parse().
> And with the following patch set applied, a shadow declaration of len
> occurred for a string attribute.
> 
> - [PATCH net-next v3 00/10] Deliver TLS session tags to upper-layer consumers (NFSD)
>    https://lore.kernel.org/all/20261113-tls-session-tags-v3-0-91271964cdb0@kernel.org/
> 
> Address this by using the same set-based mechanism used in the cited
> commit to marshal local variables to be declared at the function-level.
> 
> The size_t variant of len is renamed as size to avoid the case where a
> variable of the same name has two different types in the same scope.
> This has not been observed in the wild AFAIK.
> 
> During review the topic of consistent code generation was raised.
> Accordingly, unlike earlier revisions of this patch, minimal use of
> var_set is made, leaving other variable handling as-is. And, for good
> measure, var_set is sorted when appended to local_vars.
> 
> I am not marking this as a fix, as I do not believe the problem
> described here manifests in-tree at this time.
> 
> Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org
> Acked-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Simon Horman <horms@kernel.org>

The CI says this causes 32bit build failures (without any further info),
could you please TAL?

Thanks!

Paolo

> ---
> Changes in v3:
> - Preserve deterministic code creation (Sashiko)
> - Also remove now unnecessary ri.cw.nl() from 'string' case (Sashiko)
> - See: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org
> - Link to v2: https://lore.kernel.org/r/20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org
> 
> Changes in v2:
> - Use var.add(string) rather than var | set([string]) to add string
>    elements to set.
>    See: https://docs.astral.sh/ruff/rules/unnecessary-literal-set/
> - Edited commit message
> - Dropped Fixes tag
> - Included Ack from Jakub
> - Link to v1: https://lore.kernel.org/r/20261119-ynl-scope-v1-1-d3b0c964d4cb@kernel.org
> ---
>   tools/net/ynl/pyynl/ynl_gen_c.py | 19 ++++++++++++-------
>   1 file changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/tools/net/ynl/pyynl/ynl_gen_c.py b/tools/net/ynl/pyynl/ynl_gen_c.py
> index 4aca51396a9e..a609dfd24421 100755
> --- a/tools/net/ynl/pyynl/ynl_gen_c.py
> +++ b/tools/net/ynl/pyynl/ynl_gen_c.py
> @@ -2208,7 +2208,7 @@ def _multi_parse(ri, struct, init_lines, local_vars):
>               var_set |= set(l_vars) if l_vars else set()
>           except Exception:
>               pass  # _attr_get() not implemented by simple types, ignore
> -    local_vars += list(var_set)
> +
>       if indexed_arrays or multi_attrs:
>           local_vars.append('int i;')
>       if needs_parg:
> @@ -2219,6 +2219,13 @@ def _multi_parse(ri, struct, init_lines, local_vars):
>   
>       for arg in sorted(all_multi):
>           local_vars.append(f"unsigned int n_{struct[arg].c_name} = 0;")
> +        aspec = struct[arg]
> +        if aspec.type == 'binary' and 'struct' in aspec:
> +            var_set.add('size_t size;')
> +        elif aspec.type == 'string':
> +            var_set.add('unsigned int len;')
> +
> +    local_vars += sorted(var_set)
>   
>       ri.cw.block_start()
>       ri.cw.write_func_lvar(local_vars)
> @@ -2304,14 +2311,12 @@ def _multi_parse(ri, struct, init_lines, local_vars):
>           elif aspec.type in scalars:
>               ri.cw.p(f"dst->{aspec.c_name}[i] = ynl_attr_get_{aspec.type}(attr);")
>           elif aspec.type == 'binary' and 'struct' in aspec:
> -            ri.cw.p('size_t len = ynl_attr_data_len(attr);')
> +            ri.cw.p('size = ynl_attr_data_len(attr);')
>               ri.cw.nl()
> -            ri.cw.p(f'if (len > sizeof(dst->{aspec.c_name}[0]))')
> -            ri.cw.p(f'len = sizeof(dst->{aspec.c_name}[0]);')
> -            ri.cw.p(f"memcpy(&dst->{aspec.c_name}[i], ynl_attr_data(attr), len);")
> +            ri.cw.p(f'if (size > sizeof(dst->{aspec.c_name}[0]))')
> +            ri.cw.p(f'size = sizeof(dst->{aspec.c_name}[0]);')
> +            ri.cw.p(f"memcpy(&dst->{aspec.c_name}[i], ynl_attr_data(attr), size);")
>           elif aspec.type == 'string':
> -            ri.cw.p('unsigned int len;')
> -            ri.cw.nl()
>               ri.cw.p('len = strnlen(ynl_attr_get_str(attr), ynl_attr_data_len(attr));')
>               ri.cw.p(f'dst->{aspec.c_name}[i] = malloc(sizeof(struct ynl_string) + len + 1);')
>               ri.cw.p(f"if (!dst->{aspec.c_name}[i])")

