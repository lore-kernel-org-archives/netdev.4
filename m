Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061517;
	b=SbiONSqo/ScwqxTqNLN80HLu1ar65lo+oUwVCFysoHJbAQiQBcmMJDutUrtyJBW3TOLf
	 E1PEeYH3PsGB1I55Nn8pgDQJzBgGnnULgfNlNe+k1Il7SAo5Jw6aL2IHOdWksULtbboRz
	 nsTQh4IcjZTiqUGEdE4kFrJN0t1xH6oaDk9wjR18wIIfORqDDKUQvfoN7fJKBekERffzu
	 /D8TDSS1NGk1Gy5pvvCEhX9o5tMMae64rvbVacOGuO1vKtoILVGqPlkzU6gImjpwA93df
	 aycKsOVhFsV9BAzVEvy5qFexTetPoGxvoU+BzhjBHmwWxEWejKTvKkHj4WUREUoUBAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061517;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
	b=XoFrOB+xmjaDsUAd9I3C8X15+gIAmmRFxF1EJC1PRGS6yt7FoHchT8E2TL+CVBxng74h
	 kcYpg+dhA8KR8qVvHfo8Lfz5sikQ6Enh2CXSl6c8XsJUWxoGxSSlJfVRXxsrC9MxA0QKU
	 cNdWb3YKf+Dsl0hKbWtxHw8FY3z3yNyH8HR3T1WGulct3u47NdctQjXPgC7fVW+ibmcNv
	 ZFlnJQwULvHbEyveZ+haMrSamU1mzz1KCC6D+TKezrv7XdjniJaegghs1NgleLsiO97eK
	 dwIEcF7x2RJ1+zXJu2qjqqJmV0gGhmNcsBz7mjgrL7rqWnaNJo3YokbmcW31B175mXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sr9rff+6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qc2nHCrQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19119606A33A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19119606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sr9rff+6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Qc2nHCrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061515;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
	b=Sr9rff+6Zoq56uozxLAP0+rP9O0LrY5+/Fhi4Ji2z4mtNZODOE0Jf0QNzngTZlO9A92NjK
	j+LKPJAFetxJEEdPmv4igK2A5/ot2IIQNxhE6akarFeQzvpeG8VQJ9i8bQ+kfrHq/QbZr1
	qjxmf/V6llJJhlOQYaD2tujZNQDRIpw=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-56-JtilGHLjNMybzl8BFJgFgQ-1; Mon, 30 Nov 2026 17:58:32 +0000
X-MC-Unique: JtilGHLjNMybzl8BFJgFgQ-1
X-Mimecast-MFC-AGG-ID: JtilGHLjNMybzl8BFJgFgQ_1796061510
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so83751425e9.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061510; x=1796666310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
        b=Qc2nHCrQstzY5oF5iulgu3R3JBgE1cAjCn5DVq73VdTWVulKkqQHdVq9h8RFuAOjtG
         mKlN+HH06+qGEG5o/IhEzUi+/WnyGxVYBaQtEkJYEmB/3yYi9m8Nt0tpfdOhQ2jb1cwn
         ujS/g4m2TBAobLPCj9Wy221sgoePwzb4KlH5kR0agpaJ8ZYIs7oEMxKPliR13ainxsJ5
         sWWqzK8dVLHExQyLfb60AXQbjl3W2/qZ6zy6LVJEtgZxx2fAwGRBBfGYCe+wC9RznBqN
         TkSyraXGf5s1r+4PfFrwv+9bXYLi8YYZ2wADFEgNY5urg+jyV1i9Pnn/2MLXMw6Ad+Sk
         lPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061510; x=1796666310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8NcpJTArSTwEjyxUPxXYJuiEa0kerPmIg+75/A1aYI=;
        b=GUvh4nOo6LRHsfxf4XMtJhtb3SOiriH7iX/yp2+tVFgOX/iBbytu9IJ8Ku8E3VCYYD
         8V4zLax+l+Mj11O1GqZQTPFUffb9N0pL6KlF3N1cFCCjc7WPhzRNEpaWCKA078keWcrZ
         rfO7mXX7XqjVsvRQGsAyN0FPQCIvn+6YKLcaAmQlzmOI9DNyL9n/yfcr+TlmWFxp5zPh
         vGOFSGMWcH6tEN2QR3H3Tv/+WZLa1ijLjIt67FVZvS6j3a9nViEXTn8DQ4Iacx9jAnJn
         er7WTTWDuG1r7QhZHVycOSMTtO7CeZc9nlcovt4c8NduFoFjoMhvL9YC7xyA7ugFz+iM
         YvQA==
X-Forwarded-Encrypted: i=1; AL+hErFO4hH8NLOXcTmJ9r1kfG8UkF0V8fHbYd4cg2iHeu72yb63YpC4cZN1eB3Ks4bLhvb9fn5WLnQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8P/Imtqng0rYRyriVjqpryCSVMlHS9jlDACXd6tZf3xiv9jJiw
	xbi7dGVK5ApPnREwdXZMH2dFEB6e7ftH5GB8hSngURTFqbaC/ex+azi4hCpOkgPFMq4iHghDSQX
	Av0ze1URo2weZvpCKRiKfOxqWsJhGyvE8T+iEkJ82VIv7NCF0+yOK7RN9UQ==
X-Gm-Gg: AZFdTZfKPICspFurzo/7G8w6fjyLv7nfwN/RVCiRhagSvhLM2X9/itCoYoeX5Pa3hDp
	Blkls1QzU8cFpWCZLe3YuSk13yrEHrVuA4l11gudWnFwHI3/eDr7Ud3/9Rxo/ZmzdiS1yrvWWNh
	rlKRjTnVDEYuT3mqNFl50+mkqvwzg2WH+R7cThi6dtovJkxSD2y0BRR8tskjLebAhtHaeDxEVF6
	Npn5yoQS783P0oOkyuq56Vynn7jUuFoNFKKv/zY4DTPqyctQVUghUEBBBvlnKe6HiR4rV8H7dCj
	ZVxWaIbzZ1BUaibSkv1qj6e/HPQwB6OIvs22m6fnotfWQpSj/cyBU//G6zhTc39z07JQj0KqtEj
	tFzooGrQLWFoldq/8B1xLjxhhHf/974mfuE9lfjLksZ/Oa+y/tuUkq529O0Cga7oqJSiD2hcBDo
	HHieTdoWg4CrA413IB2Rp3gqWRmdCjHyYpAAEddzi/fkP1
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr710029005e9.21.1796061509913;
        Mon, 30 Nov 2026 09:58:29 -0800 (PST)
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr710028615e9.21.1796061509545;
        Mon, 30 Nov 2026 09:58:29 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442995sm1001954615e9.2.2026.11.30.09.58.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:58:29 -0800 (PST)
Message-ID: <4bcd6f8d-a48f-4db9-9a19-93e76ea27406@redhat.com>
Date: Mon, 30 Nov 2026 18:58:26 +0100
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
Subject: Re: [PATCH net v6 0/4] net: dsa: Fix various issues in rzn1-a5psw
 driver
To: Prabhakar <prabhakar.csengg@gmail.com>,
 =?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <clement.leger@linux.dev>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, linux-renesas-soc@vger.kernel.org,
 netdev@vger.kernel.org, Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 Biju Das <biju.das.jz@bp.renesas.com>,
 Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123130852.3420491-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 14:08, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Hi all,
> 
> This series fixes several issues in the RZ/N1 Advanced 5-port Switch
> driver, including the LK_LEARNCOUNT write mode encoding, VLANTransmitted
> counter offset, MDIO clock divider calculation, and ensures the driver
> data is set in the probe function.
> 
> Note these fixes were part of series [0] as suggested by the reviewers
> sending this series to net instead of net-next and has been marked as v6.
> 
> [0] https://lore.kernel.org/all/20261120002549.1908299-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
IMO no patch in this series is net worthy, even less stable worthy:
minor issues, broken from the first revision. We are deep in the
release cycle only most critical stuff lands in 'net'.

Applying to net-next with stable tag stripped.

/P
