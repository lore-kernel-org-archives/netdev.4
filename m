Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101139;
	b=ZdEyeKBfpP5d4AsWQBp+Lld1+9VXsFxcJDdNhkPlyWBkwk5TtJiD78RGXH+Y8Tfx8U14
	 Zvs4OvnGd2TxP8QyIBS1VUJxRS86OYmdYECc8YUj7OZx8TBYe0f8a80NcVPqfqZDJyKFg
	 9ZLIc99Vp719b9PWQQIl4TgUSal47rDDoBuHYTENEVmRG2uFU2dGzItbG82BLzNM9UeAc
	 JvdMPevNVquFRAAatE1ig7Sui2A0EfYjLjgDo72nFCymb5onp/bek5ndDlqiu0JTjRj7M
	 KjV7SgwMAx58lDIUKSMQbfRmjrfc+XbGnVQ56Bg4aZ6jkRz0pQ0ac+zUsVHLUj06YFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101139;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iylhVEvoUWuUvmY4sZ9r11imK6F1U8P8mGhgIvR/76I=;
	b=gbfKYvOHfcnQTey4Ze7sw3zzn6/AXgtinlPQHclyNp2o/ASLMKqtaWKv1m3pGO+TfqFx
	 FXuWCrau3a/LE8cz5wQqZC4ZjncTsoaUs2lWNaxfT55hoq6NUhGlpmbCNnjUsdo+yd3Bz
	 JtoHHGl8vhpJJrgfc2QzrAYbQ0uUCSD6b/YK7bCEQkjhRc6IEcMQL9Yq2cHQz/Mh1bILX
	 lwpCxmPkQownFaxaBleK46E+pNBypf0kINPU6XJdP9fyGFzFM+4NHU21wRmqg6TpyYDkH
	 Vx1J11Ap2schvEXCqkKkbKHHJouSCWQluPAwAnouz8Aubm04J3av9B7AMauMCbFnYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D9n9JgyF;
	arc=none smtp.remote-ip=91.218.175.178
Received: from out-178.mta0.migadu.com (out-178.mta0.migadu.com [91.218.175.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F4F606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 08:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D9n9JgyF
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pJH0Oz/v6V+Wh+zSyvo8c6OmYEMLfOpkhV8ERZQHlKg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798101136; v=1; x=1798705936;
 b=D9n9JgyFMfQVUqtYBoBmTG9JbritmlAgGULseuTVTI8x0k0T0PjWWUFHlAuB/D3HPmRh1rA8
 THqAvOMtOk/RCaX0lJQazEL9UduSiaPcUW1U56yi075zgZj73hy576S3ZArhtKmNZsDglvTc/AC
 p6awXM8ic6pRJGTF6ES57Rbk=
X-Envelope-To: netdev@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3c760b516573d98;
	Thu, 24 Dec 2026 08:32:16 +0000
X-Mizu-Trace-ID: e3c760b516573d98
X-Migadu-Flow: FLOW_OUT
Message-ID: <229e43bb-166f-4e87-b9c2-0c124fe31aeb@linux.dev>
Date: Thu, 24 Dec 2026 17:32:05 +0900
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
Subject: Re: [PATCH net v2 1/2] net/sched: cbs: update all instances on link
 changes
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: victor@mojatatu.com, jhs@mojatatu.com, jiri@resnulli.us,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>, netdev@vger.kernel.org
References: <20261223044948.5912-1-zhiqizhangg@gmail.com>
 <cover.1798096720.git.zhiqizhangg@gmail.com>
 <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
From: Xuanqiang Luo <xuanqiang.luo@linux.dev>
In-Reply-To: <e09c9b0e17ef2d8fd63e9739cddc80c84b0ca073.1798096720.git.zhiqizhangg@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 2026/12/24 at 16:29 Zhiqi Zhang wrote:
> cbs_dev_notifier() stops at the first CBS instance attached to the
> notified device. Since new instances are added at the head of cbs_list,
> only the most recently created instance refreshes its port_rate on
> NETDEV_UP or NETDEV_CHANGE. Older instances continue to calculate
> credits and packet transmission times using the previous link speed.
> 
> The CBS instance list is updated by cbs_init() and cbs_destroy(), and
> traversed by cbs_dev_notifier(), while RTNL is held. Drop cbs_list_lock,
> mirroring the taprio list handling, and walk the list once under RTNL.
> Query the port rate lazily when the first matching instance is found,
> then store that same rate in every CBS instance attached to the notified
> device.
> 
> Keep cbs_set_port_rate() as the helper that stores the rate for an
> individual instance, and add cbs_get_port_rate() for the notifier path
> that needs to reuse one link-speed query across several instances.
> 
> Fixes: e0a7683d30e9 ("net/sched: cbs: fix port_rate miscalculation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>

Looks good to me, thanks.

(One small process note: please post new versions as a separate
thread rather than replying to the previous one.)

Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
