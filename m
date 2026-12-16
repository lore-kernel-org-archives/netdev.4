Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445793;
	b=boHDL8WmnfQvhowYK/vF3KgIs8vD88V12tfGwSPtAzMJz5TnoDvC/VhLoFucSzbze19T
	 5AWWLso8GZ6huj7vxVrYG3rFgyvEM2CZOednqTtV1cnYXaYx9TNXoFgXi9rB/9SpDJZny
	 Abmzee29UAFCyb44Yu6gAMvDnaf/uqwldioLG6vMphnvYxtO+J5o09o7HGTe2OuFV8YSj
	 jsdv0t3aZjVWKqGGv4qQVDA65VtMK4d29GUZB3PC1qW7h0/WqvwJJzHSeHeozw/BtLnJs
	 V1U7h2JkXgWhi0iE2HIIsp7CwTnEfSIrnlkOeAvwVdAaQFBKReZR5Dod0B5pyMuCmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a0/hdqnW9PPK89zi8uTEzUpy5DaG6zd85GYKdUQgrVw=;
	b=DdThm/8aWx9LpBY1yOJ5BenKs5BE9K9cUh+TphVVUC2uNdygCn3jA1SB0zPIQUlgI6dO
	 QMl+nqZoKGe+2IU0XRacuOoEQGc7i/isv5diEOGBg+bEqexz/zXbs0fdyUXOjT+kZly44
	 J2tCFl8Q8j7ABdO4e52m+iSsTOagzZveKeuaKRCPnDDGdCYYObVBAWItwCpHBqwxS4Q6Y
	 BGcBfh/dCWL02vY9K/FVeADMTtFJf/Q72x7EEPFHc+jW0Ow21YbWyTqURm/0SMya/EdIP
	 veLNpl+44v92ok2n7nF91HCmmxg9KbssrqG7VQsdafY/LERX8cAeOswM+mH2/TNAbfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk4WFRqt;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA2F606A320
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 18:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA2F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pk4WFRqt
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso3722307eec.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445792; x=1798050592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0/hdqnW9PPK89zi8uTEzUpy5DaG6zd85GYKdUQgrVw=;
        b=Pk4WFRqtzHWLG6M8GPhPMGwhXIDVpFrUCa4N0NHRPGT6idUpro9ewHQe2w5p3T8zD8
         mrkPMN+xkQnbE3dhR9CBQ6x+3Zoip48Nj/YhzO5MCg4dLpkVQURDlvh/DoO/4v1l49lI
         w8wTat2yn6GtMN7KrmwwljRdlEJaUM1X4rcWMdtlV5ANqDphU6siy1ooiAdRBSs0RQgu
         4dIjTkuyRpXU1fpj62qW6aPlAqRX9MVhdbN21ijiSJF1xSG+c1TkGaa4Lmh3JmfRc77i
         Diq+/AVoVU3V3p08TJc9F/QP897QTbFQA3JwaDmsaIkdBXLIwNbbEsFt37hqj5AjtD6G
         fRMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445792; x=1798050592;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0/hdqnW9PPK89zi8uTEzUpy5DaG6zd85GYKdUQgrVw=;
        b=xyCvAKfa06blvloP6QrSHakt1aiMEoJu9jpVTQOs4Mj1Gly5QqeNj9/s9ikNvwmjPz
         OLhZUX8wLNWK0UPRZGJzHdOnFFWG30gL0AJiMhFl1ZdfNwU3npPX0Kp7hKUZZ+c/pswy
         dcyExb5Gc7DoKK++lkB5oPTAxhtdKDrUod2XXF84sZi7t5AvQcIDd5O96a5F+OM82UzL
         oi05pEJW2xhfntGbW+ntRmr3PyaVNxFr92KA8831XSczpqmuxOm+U8fAqHsy/XxmY0Da
         DwZdkffFAcq/iBws6oaoogYGOIgpnczV2a67Axm/7MawrzmCD6B/mzsM60dcp6qe3+RT
         mIsA==
X-Forwarded-Encrypted: i=1; AL+hErEApjmqGJ5yA0R/ywIC4lV4OLqsq7oJjau9bt/15YSKSgWS4RMP0T6i0oluBN1Hk28NLK07JdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVJblaHMmqkRsSRWbUPlsF+a81uD31MzHtCcb2o/BOJaK7HPZa
	WO2rcDwkFqC4dDgwz57oOssIZnGjfQAu2GvnKbQ4xcwNCvZvG2xZQxmp
X-Gm-Gg: AZFdTZedj5xCWCWOTVUke9ybuRruT0+xcXFDRbqCoWJiY7jHlNZooE5sCFbmqKNJBmA
	rQ0ShQjTJ4LynSStlAqFum2i5kiwpMBR1OzYZkC0igGnW51G4lWHHTBlJxm+4H7hqTdq4/EBvrg
	oay6slAaOplDqXYhD/XNMNJR78aCUZZwaHIix89ihdZ8qof07ByDkTHyF6OV3knwX5L+RfgnXUK
	FTzJbbgOYZjowv+WQ0GZVeIm+hXfn1yfNuC0rcCRM/inLmhfuiS5aizfaRZqfFqVcBWEHGl2kkZ
	FFpI7xMsqG0qspBMvi9OFYevff+gmRDeJeTxYbImXe3+bFJKt5eeIR7MCLWimIolffi7EtomIN3
	bb5aoP2VRZyD8YrssbM/WD2RXXCGyD40/+NfWwaVJ2g2v0sdlVw2IOHh5BFf32/u21JbCc1OEsG
	k47R3LYQtgCqKkBu5aFXB/kNCiEk5cLKAjQ8GhVLDG50LSAKJQQpCxmicmb/xgXhx9jvbRRRVrj
	Ktj5Lw/X9UrSs0HKE5TxgePGzcvzd7vxqWd41NdSSt1x7VX4uG8RuiTO9Jmqc/CfR831Gjis96p
	xR2Ui2Ow+mIlaVi5kijRp0XyhC/Gea6fzsQVmTh9Z/DEyUzP04eJ7dXWd9ZvPOBq/5VSeaxClOx
	gGMEGClwxiSJZXg==
X-Received: by 2002:a05:7300:5b95:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38a53f8f604mr5068190eec.5.1797445791570;
        Wed, 16 Dec 2026 10:29:51 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e8::1450? ([2620:10d:c090:400::4:678c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm13449576eec.5.2026.12.16.10.29.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:29:51 -0800 (PST)
Message-ID: <036776cb-f491-4031-b82f-defab28b8465@gmail.com>
Date: Wed, 16 Dec 2026 10:29:49 -0800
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
Subject: Re: [PATCH net] net: shaper: reset the node leaves count when
 deleting a node shaper
To: Chenguang Zhao <chenguang.zhao@linux.dev>, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Cc: hmohsin@meta.com, p@1g4.org, jiri@resnulli.us, netdev@vger.kernel.org,
 Chenguang Zhao <zhaochenguang@kylinos.cn>, stable@vger.kernel.org
References: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <20261216123516.2392578-1-chenguang.zhao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 4:35 AM, Chenguang Zhao wrote:
> From: Chenguang Zhao <zhaochenguang@kylinos.cn>
> 
> Deleting a node shaper re-parents its children before calling the
> driver's delete op, but nothing on that path updates the node's
> leaves count. If the delete then fails, the node is left behind
> childless with a stale count. Later set and group operations start
> from the stored shaper and keep the stale count alive, so the usual
> leaves cleanup never reclaims the node, and deleting it again sends
> the driver a group() call with no leaves.
> 
> Zero the count once the children have been re-parented, so the
> leftover node stays consistent with its empty children list, as the
> recursive parent cleanup in __net_shaper_delete() already does.
> 
> Fixes: bf230c497d31 ("net-shapers: implement delete support for NODE scope shaper")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chenguang Zhao <zhaochenguang@kylinos.cn>
> ---
> 
> This issue was caught by the Sashiko AI review while it was looking
> at my netdevsim patch. That patch still needs another spin to address
> a few remaining comments, so I'm sending this core fix to net first,
> on its own.
> 
>    https://lore.kernel.org/all/20261207082349.1017115-1-chenguang.zhao@linux.dev/
>    https://lore.kernel.org/all/179686951767.3148.9460371893455684572@kernel.org/
> 
>   net/shaper/shaper.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/net/shaper/shaper.c b/net/shaper/shaper.c
> index b65b356da16b..2da838d4a4b9 100644
> --- a/net/shaper/shaper.c
> +++ b/net/shaper/shaper.c
> @@ -1229,6 +1229,8 @@ int net_shaper_nl_delete_doit(struct sk_buff *skb, struct genl_info *info)
>   		ret = net_shaper_pre_del_node(binding, shaper, info->extack);
>   		if (ret)
>   			return ret;
> +
> +		shaper->leaves = 0;

Hi Chenguang,

Thanks for taking a look. AFAIU, the fix for this issue is not as simple 
as clearing the counter.

On the delete path, the core first moves the children of the target node 
to its parent by issuing a group() operation, and only after that asks 
the driver to delete the node. So if the driver's delete() fails, the 
children have already been moved and the node is still left around. Your 
change fixes the stale leaves count in the core, but the operation is 
still only partially completed from userspace's point of view (userspace 
gets an error, while the hierarchy has already changed).

For the device state, assuming the driver's group() succeeded, the 
device should also have the children moved to the parent and the node 
still present. So clearing leaves makes the leftover core node match 
that state better, but it does not address the larger problem that the 
failed delete already committed the reparenting.

I am also not sure how likely this is without a driver bug or some prior 
core/driver state mismatch. It is not obvious to me that the node delete 
can fail after the reparenting has already succeeded.

IMHO this needs to go beyond just dropping the count, or we need to be 
explicit that this path can partially succeed even though userspace sees 
an error.
