Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571673;
	b=4aQjPAtJBomFBDGq4wHD4AtNiTBFtlbsSvN7lDvJdNceP44Rwb0dmo5MrwCEfiWY5KHr
	 ZcenbMF9rxC3y6MUW6iiLDbK47exq4p3j9QnNqDLLCbVFsMklW44iJuCaqrC51j+ZXgh/
	 M2vqLHr4aOw6XMYNogiqkzm6Pp45JfXMnrmEUGBe4KvWEgNkLLme2UdMgvpuUrts6Q6yd
	 NkRjIOE7gu5cXXQtwAYTSJEhKVHivpHfNeanPhovv/jGd27GZDesdx4A2wLj82hRyUI7F
	 HFE8AiXjEMybBIS1xde7pCS8/Chdsoww2qD6ZhoUifztZeLfEONo1wcMZupAvNu2umQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=a6qMowyZbCcwR2xNUVmFAstjFqjG2bAyFErNXxlq7x8=;
	b=3FcDUS+akEdjGLFem3WZdUaEUDQkqZ+3hSIvcYlXSnkbgdNwZPjcEEX6buZmX1i0e0yt
	 CSusHmi75BDERBYvcQyYJMThK7qut0yj3rZuG8tXk/w4ysN3SMnBWRThLUW+mWHw8mvON
	 qxt1ILrhw0EJpTnV9lp368p4rGE8X+FA/Yw2dDI/jyweH/K+VPebEwBp0DyGgF+MOzcL7
	 IIi0qR/Q6jtYGb7OsA2Wg334uZ4Af9RsVLcLCfyUFVflOocEWzHUaEK2PRbnmlO4Ex63k
	 ezIiYh0PkXCZR5vYUJ7cLtJLytMAMv5RDYPDU5LETixnXL9OCCAfTR32LxMa7r2cjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5zUWdSc;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC3F606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 19:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC3F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5zUWdSc
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92481e59299so10014456d6.2
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 11:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798571672; x=1799176472; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a6qMowyZbCcwR2xNUVmFAstjFqjG2bAyFErNXxlq7x8=;
        b=W5zUWdScE2cnKo3qnskETZqN4Ax6YR+77crvqhvFP+az/EeOh9YnHciriQNaph2aVV
         sgMlVF1K+ydl7L92iqD86S7KLWJUxe9bhbNG+mD42Xcn1+qgML+DtzXHoNXOdoJDT9B1
         LTz2F7Qhwgl4N9v6LFqzZa5xcJU87Uj3/xiKF6LZunvXbH/dJYkw53QOGkHafsDL8MKo
         SKcDJp+yQhFXm6dI6OKrTDAKUpiz3b+xsyc9JM+LB9Zz1wn12sovJDvTJAvwje232mIb
         jlA8UCXwFPKqPWqQlc4dgyGFHjFPUSD9Civ9gOTTRtKjVjbsAQ1FcB8UXPFF0yQP0Kq6
         /tTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571672; x=1799176472;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a6qMowyZbCcwR2xNUVmFAstjFqjG2bAyFErNXxlq7x8=;
        b=g+9fFkduP9iqoi319ypNIhIa0xfuSEWORNOjmUbcLcmpB0kSn0ArS0w/pUIbm2L425
         iSwhD6I3VFzc4KieQoA8vtG4UbsPFyt7TYo+MbofPn9UCl5Xy9uBQbsAO55tWMaGlyIM
         mQzgenNTJ8K+OAYMck4Zsg/xq7ieY5nbv2Fx5xLaqg/9FdY5V8hpSFOR8DMVNpaLRIfL
         ghZa6xcyFai+gtcGIpb6GxX9q8Vd+oPqZJGVEk3X1vVi+iL3iBC+G6Ls52aEyOoqQ4Y3
         nVS9nXa8+r6aAlxVJDC0vujx/F0BHrwAMxhtQe8cbMh0bzm/bcFoh1jcwrL8iGlLn0/B
         g9nQ==
X-Forwarded-Encrypted: i=1; AL+hErHomkTdESNXI4ov4Kgj9sotNEF88/av/X0T2gDl1oYFfF+VhliaBb6ZFjv6jzU+z+mhdoJ6h6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNZLDgIGuNnqeg2b+dHDzKfohFeVHbCVQI5qX9f3CCegNoZukw
	fA66xQM2B96UarawZnhrUCuNbo3CkWV2P+G7sMkyfhp6yhf1yq3YGvvZsaifYYLHZvCM1Qd8P2Y
	BTM6NNOhPYg==
X-Received: from qvjg3.prod.google.com ([2002:a0c:d7c3:0:b0:926:5ea6:f3f7])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:310c:b0:926:508e:78f8
 with SMTP id 6a1803df08f44-926508e79e7mr405257906d6.26.1798571671702; Tue, 29
 Dec 2026 11:14:31 -0800 (PST)
Date: Tue, 29 Dec 2026 14:14:31 -0500
In-Reply-To: <ayTeBgM2CFKaeW-7@fedora>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218015817.2859365-1-baoli.zhang@linux.intel.com>
 <20261218015817.2859365-3-baoli.zhang@linux.intel.com> <ayTeBgM2CFKaeW-7@fedora>
Message-ID: <willemb.52c5fd72e915@google.com>
Subject: Re: [PATCH net v4 2/2] bonding: cancel the slave notify work before
 putting the slave
From: Willem de Bruijn <willemb@google.com>
To: Hangbin Liu <hangbin.liu@linux.dev>, Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jamie Iles <jamie.iles@oss.qualcomm.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Simon Horman <horms@kernel.org>, Hangbin Liu <liuhangbin@kylinos.cn>
Content-Type: text/plain; charset="utf-8"

Hangbin Liu wrote:
> Hi Baoli,
> On Fri, Dec 18, 2026 at 09:58:17AM +0800, Baoli Zhang wrote:
> > Commit b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before
> > freeing struct slave") moved the cancel of slave->notify_work into
> > slave_kobj_release(). With CONFIG_DEBUG_KOBJECT_RELEASE that release is
> 
> CONFIG_DEBUG_KOBJECT_RELEASE is a very corner case. I think this series
> should be target to net-next.

Good point. Since it's before rc1 I will apply the first patch to net.

Baoli, do respond to reviewer questions and optionally resubmit this
patch as standalone
 
> > delayed, and by the time it runs the bond may have destroyed bond->wq.
> 
> 
> After kobject_put(&slave->kobj), the slave_kobj_release() will still
> be called even bond->wq is destroyed, right?
> 
> > 
> > __bond_release_one() queues the notify work while holding RTNL, so the
> 
> Do you mean the slave->notify_work, can you explain where it is called in
> __bond_release_one?
> 
> > work fails rtnl_trylock() and re-arms itself with a one jiffy delay.
> > destroy_workqueue() in bond_destructor() does not wait for a delayed
> > work whose timer is still pending, so the timer can fire later and try
> > to queue the work on the destroyed workqueue, which triggers the
> > "cannot queue" warning in __queue_work().
> 
> Honestly, I don't think this warning needs fixing. It only appears
> when CONFIG_DEBUG_KOBJECT_RELEASE is enabled. And the notify_work will
> eventually be canceled in slave_kobj_release().
