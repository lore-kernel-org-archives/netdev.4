Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026417;
	b=E7CiQWqqOfXTeCqUyBHQrGPdC3cN7m5iYIwIPtgIBokKnmTGnk3qureDlbHU0Z5l2Ov2
	 HWFkv6Xq7StUdUFuNcv0lHcvqKTC+1DzycacmC9haBiJq1pnRDicIiMobWZHyYkpDK580
	 K9PF/1PtG/cIbDPi4V3W0ghvNbXT30SnO57DJsucH12+PAcUZbrVZyMrt1+u1Pu8FHE+J
	 hHGX9z3OgojRLg+5gO8rnKckUnUteAFjynEV/a3v8TE+PUKDSllx79DVRkS+nApyfJUUk
	 AB97kXMh6aeP2AcSas34uzcCRPiN9bhJqbL2xVGW0sehDG4Y/fPYC4UpGKjB/PyIOvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E9C3WNgiF4skAeIh7uheB/fQVPznVhTLfq4qRy3S9hQ=;
	b=bBWKieoMvi0L28bUs1VWVZlUCQj1R0b2hyqJVW5qFpcmO9bHQrmnbgxh0bd924nCzbtf
	 RoVnVxe/ZFTmF048ZowJ0R2asAllLPmwt9doEoqTwS41sOX00fQ5U74PpX2G+pOKy5yO2
	 nytOhGTxrEwYTYNyu2z5zlno0oP0xPojEcPy1GIWrroCr7VlvO6OvheQAUkQB2wuu/aVG
	 B3PUp2R2LMD4UOtY4cd/8r/SoTR4gUk27Jq6UH/OtHZ3voQ2dN0F6/DbE7DxceLLejltr
	 zzbYrAeM3YSsVZ/ryAGj8E2qxiM71f2WOoaEokkNppH756Uss665wh9QEEeeYQth0ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b="K1ZK/VMw";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7562B606A329
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 22:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7562B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=K1ZK/VMw
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so13483105e9.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 14:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797026416; x=1797631216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9C3WNgiF4skAeIh7uheB/fQVPznVhTLfq4qRy3S9hQ=;
        b=K1ZK/VMw68jKxALoT9FYlfqQBfCyjsvKxtyw1mCKK4OJik3P1cCwpuhTaP+ZScA7+/
         XHjxf0Mq8PD22YECwCZzaoJzxpNb1sb5C8u988VqLY30njxRWAFWo58IT2b4jYplETPc
         fcLA/A30BRfyonOdvcj6oS0PsOVwzamIHumk7Fe57aRrhykoPKEf0H5NRtZZlh3dm+IA
         yD7CNgT/FALvFk2JdcjbJ8/S0/umoZp09F4ZdN4BqcyyB1KM/T0Hk7PVgqv91lCMWd0p
         dqIv+B9xMQ7b3zSmWnD/5Rzbvt018faT2+6O9RODjg7GeI+WwiQ0nNqw6N+00/FQNuRt
         9CgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026416; x=1797631216;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9C3WNgiF4skAeIh7uheB/fQVPznVhTLfq4qRy3S9hQ=;
        b=Bm53LrOwDEhMb3D2IEtNwAB3+/N3H+YFigsatI1dpd6+bLGgC+DWD+SWQGOonFL6FJ
         XOXauerJP58SJU8UURq/JoHrUOOlH2nfJ57Izy0Ie6VFDpbg3IJmgMzU/4rrsLX44f3x
         oX5XXdKvUUVxBv/OKkmO/1lB7KULY7Xzydeox00L4iPsbDHirY3wycp14Oz9mISjfYcB
         cpNPgd56GmfOrakwLqKtxr1CQL6YR9jZAjucHzz92K2fpIFLIqRvB1uqexrQ7UgsfDeD
         1QydacP+q61xBGgLxK6Xy1kq9LLktTWqiRt/ef/hFcXqAjxL9Ut5vAmwHTvrsK6EsJ4Z
         yTyw==
X-Forwarded-Encrypted: i=1; AL+hErFq2E8oKa4aKrWdkxxGj83PgR0PrAEQYV6FSRWUYI9v4ijovqgcdTR5xxDqvQRBeJv7wZI7DMk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ma7rdwYCutkxKoOSb+4lC2w86hBI81BMh4njXpGmljbsVfuMB
	N8E8DpuCWGYfxOMk9TsLnS/PfOobCh7HT6doHjudldvpW9ihg/nCLo8pLh+oDdejiIo=
X-Gm-Gg: AZFdTZfkqbSc5nhBC/uDhi+zHIlhfeYfe7+4oyeEyZusUeRVM1lNmhgJ6eAq2jb7jV7
	nI55aAbwThhf2SsHZ2pbz7r9JIkzDyekeqP7yicE7+5IQH6NCqbADJ9zUZbcYkAM/Gh/905ou95
	1WdN+DVY9pCv+KEjrHnS1y4ylDscMN/njloQJW09qXVEpuX4zrihg4HYj8wH0jzBl8+VG8AMlui
	iMRM4++4/qXVQG7ulnzovH5h14wdfAF1ErKuaFKjwpHBmxCXtY7zF+MIzKZuVO01boe+VOjVGDc
	YWywH6FCR3w+ccJx3VIfZ6DGSXrk3H88hTMyyIYQyGV9jr39ObJVqct7uK7Gijl795YjcO1wjv2
	+iIJ0BdnKkyhU2f8+f0pLYm5x2B7gDVwSD7HYxu/A8VnDtoAw7vPdY8ZTwYSeWWXGL4lBCpbB/s
	4RsacIaMA0kPmQeW/ZgkPHweryrLpGezoirLr5ZrrAY6v7KawPx7al4ZOmU3RQmvm/7EkRBydCZ
	ovMWX5A2nwzcv2q8fHPoFP+8pUEcj85/MwrCbnI/XfW3KIVseQ1koyTKcvlw+JbKKmZXpnV7pkT
	M1l+6kAjOAHO1HpCWx4CyIPxJjJaZj1NmzeEyuFDyaHLW0ZkCB2tFxVR4B8=
X-Received: by 2002:a05:600c:4e48:b0:4bc:2b0c:822 with SMTP id 5b1f17b1804b1-4bc30cfbc3emr25099625e9.17.1797026415263;
        Fri, 11 Dec 2026 14:00:15 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm63859055e9.1.2026.12.11.14.00.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 14:00:14 -0800 (PST)
Message-ID: <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
Date: Sat, 12 Dec 2026 00:00:10 +0200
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
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 23:14, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> A later patch installs a wrapper program in the driver or in
>> dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use
> 
> This conflicts with Jakub's
> commit f564749b3b26 ("net: record XDP programs propagated to lower devices")
> in net-next. There netif_xdp_propagate() does this for a bond slave:
> 
>    dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);
> 
> So the wrapper of the bond becomes the legacy prog of the slave.
> The query in patch 10 will report it with prog ID 0.
> 
> Also dev_xdp_attach() in net-next refuses generic XDP on non-Ethernet
> devices.

Thanks, both are in net-next but not yet in bpf next which this is
based on. I'll rebase on top of them. The lower will register the
shared wrapper entry in the dispatcher and won't report a propagated
wrapper as a legacy prog and the eth check moves into dev_xdp_validate
so multi links get it too.
