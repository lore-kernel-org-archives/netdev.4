Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508912;
	b=uSJEHvSSLdvAwU+dBiDT50M7MNMCk5ahzCWI0xCuxCwckmAQplESZ1s0ND88oXayMGP0
	 y3i2erv5Juq6zThUt2izOuEDMrv4R6esBiVSpcv6KamE2im+CMbiWI1YHMfW/FYsKEmNC
	 RdZiNBqyxVPM5B6sypn8PZFR66WFGEElHGLI/LPnj4t0g8ewEX0DG2zXze5QnWtIY1i74
	 2BgiUIQW5HSi/bdy39I7vQ0rvGD2TwQA1tnAHZLCfrjUKUWNeWHqTXneuyM8czeN3ZwxT
	 SBJZiIWt/FQ3bUyLO0/hBIRsnfIBUfMdFQfae7AzLm+lJQ1ak+puurpPxgGXgwuRB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508912;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
	b=tbMkH6erhG6A/lIjFsRgyhjsDy7AjvMIPja4715vn1NXlDcDVTZiQD2NJDZO3P4vkwV8
	 J9Vyrf9l+KMpxcsu1Zq1zjvLKhff9SWBxLieuvndCasalAGX97fUOr09ApxeaB6gZhJvs
	 OQ9EaCNO1W19fgFPHIJSJcUSNnZq8SY2XoAjiKsyq+jvXv1bnSYMYUyVz+hA01PxLj3Zv
	 atg3VohVnCW80dOe2T5wS1IAHPyqSIV159qMiAgVnyShPd0vjjBVk7h9K28g1f7Kg1z4n
	 XpM6tQfCS7vsRniHHsHoQAXT0p8kd5GjIqlBZs/bsKfocG4os6LosqK2t1bIqRxQjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NGbdAsCf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AAo70neI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36B0606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 12:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36B0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NGbdAsCf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AAo70neI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797508910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
	b=NGbdAsCfkeA5u3CR7vPM0eIVbX8jdUhnqW4wK5B+Git1Rx8aL3BPfegcaX3vJHKVt4xSFR
	XAfB45nAVTr/qsMNqvczjQixFSDkyKICYppfQ7UyEcQ6fWh4XE+I4AwUpgXdvRZVX8d62t
	Ygu6zuSrwl4lGPcNiDZ7Az3v4qVagAs=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-696-0rEGf5z5MQywd_5wzQdzsg-1; Thu, 17 Dec 2026 12:01:49 +0000
X-MC-Unique: 0rEGf5z5MQywd_5wzQdzsg-1
X-Mimecast-MFC-AGG-ID: 0rEGf5z5MQywd_5wzQdzsg_1797508908
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so10089985e9.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797508908; x=1798113708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
        b=AAo70neIK/vOaIyr4pLmQ1TOWp5jtgIW1ADoFeYAJNf14aWr8JBv4jOjLdWH4osqaL
         nwHTkBev1S2C/TjGE2ffxFPxV3x3OZzFNbWDuRusN4db7VpfbhcNqkCkW4+3Xtv6cl37
         gMsxBN8T901JSKMK32lJCJnTEk0+QqY8m/hsz7PH9ab/ZcdtvsBwccgBIBfEJKPDCiqM
         7l75gBUcxHlRz6xlPUH7KX1mGz8p/BSeOFV4QEWca/JcjCsaofZ16zOqreFNGpmlTHB6
         FOBn10cF1Zq/ewu2SsUj4LWQDITKsEIz/wwopvvw7RscctWvJrjJW9GYZUMIn+sv5yJM
         BZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508908; x=1798113708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
        b=F23ViH4NbaqoTOD6Boi6nVaANPwv64/K31mv7cnS7+WtSooPzqa1HDK/INwnNAyGw9
         w8S/6kwsVy/0t5tSxPFEPvM2eCAEjfoDteqno+chFwe/btlApG3trlNHaNFIvNqWjfBa
         /aCCcDsQphMXLihyrA8qRhmGLhzdSZPSp+IPJF2VdXy6xtQL1QG9ySy/fCP7rds6HCQd
         U9UpUhVCF5K1REuqkOF0djYPn+JILqDNAG7tqi1CHEfzTpGExOAVRxDR4lbMZHQe0uGx
         2xlziZl6Ca93Xs/gXx0BnlICZFHqpxIQzSyhiY43VHEhErGJSuotHjnFOu++IeF2q37P
         GLIA==
X-Gm-Message-State: AB4q+uHVkmSYmjwPYzPI3PDxJMiYuWWAMVjtdITrniZnXNqr93gJq4id
	145uilZibWm7DHwWfAI3IjFkDjQjwxGJkyCCuget9U3+SK2I5X68sAi7LM1Tl3Psn/GFr2Fjz6N
	Se1bzaHh98CtbgQSx9HmNenyNBhOHSYhZHGinRbumY78Gl2/lD/1R13DFwQ==
X-Gm-Gg: AZFdTZczCZDbKUxoaGs792R54yZMW/ILANNKoaFyIvpaJpEWEir4RHj+/8+ij5zN4/7
	VrTUz/zjAtcKB4B25UuORHgloPVMArsyjvV5QjK/Oc09HYqOV03Rgjf5pb7GNZXCKy4Mama/38Z
	XjwLeBfe4/OVazQmZOuqvVkmaXpwFWhumMLbjPWJirgeje3EnfyEOnrRBD54DghuoTUDPRMWOYj
	c6OWDQ1XhuRdZHfuHnSuL0tW/hYj7Z7Z06KuTMbo+OGTgKUXzeVNjkpzeCbfnypI/5YZ1dGTDne
	oYhiZHjCcGZHuj6lSq49KMVdNCnu/X/w6Jneb6LZJV0z/cSq/G1PAUqqjGefOZ/GrML6dgDxoSt
	T52kgxAaclub4CSFJucMWHpHwUuYh6eTazDNJM/aEL7coLq3T2pW/FtJLcqdfdW4CA2JMOvtlQe
	WDrC8knZSTeIs6q/CJiuOmkbm9e822/fnDGxV5GV4B6Pffuc6nJPuJEEE=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr27141025e9.18.1797508905933;
        Thu, 17 Dec 2026 04:01:45 -0800 (PST)
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr27136115e9.18.1797508893108;
        Thu, 17 Dec 2026 04:01:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm214590575e9.3.2026.12.17.04.01.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:01:32 -0800 (PST)
Message-ID: <b19e20fa-4e9e-4bd5-969b-efe61109661b@redhat.com>
Date: Thu, 17 Dec 2026 13:01:31 +0100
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
Subject: Re: [PATCH net] net: phy: micrel: init PTP state before registering
 the PHC
To: netdev-bot+sashiko@kernel.org, yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, richardcochran@gmail.com, stable@vger.kernel.org
References: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
 <179725276247.3136.15874756186597466474@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179725276247.3136.15874756186597466474@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 13:52, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The patch is incomplete.

I read this one as: there is 2nd issues producing a similar splat, and
such issues needs a separate fix, in a different place.

AFAICS the issue is mostly theoretical and present from day-1. Moving to
net-next and dropping stable.

/P
