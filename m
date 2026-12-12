Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089048;
	b=qb3Loqx4pY3ACeESp7HzS3kTHgw8LxMTBZkWJl0aWjz/gO810+uI3qr9y5lVx8f4M+WI
	 6CRpqeSqNd+u/VWRUfEOoKtLAYfX+c+/Le6ibUIluQrUH3jwwUCs3QJS5W5emkJxsQZoW
	 WWN9Nre3i/MKuxEQZE35lNpbUxEmq8syndwaHKyU4FHVeOGDkrtm/dcZJG4Mhb8gDla4A
	 XMoPmDu4HP+59YZn7iKXff9APPDDyxhUU1p6D9Ih7QEMdk5+fG1jPhXdorKS+JlHo6aDS
	 LVrw9JhbQFnXPGslhdtkL3IubGCI23cEbgV+XMhpP/vy3j5ilyztAUn4aZoZ/cxgryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
	b=yOpG5vLoDbhUM8OuQ/Q75eh7Zm/7CsEN6nmQ/UtXE0wLGL///hcxRFc94Yo7RSiev5AP
	 S/q/cQzfWaWZy9GYen9Gw/XkFAb9KoQ4wfUsf5HoX5CTrKvl+d+q1p1H0xsawMDwmNOyJ
	 a4oydH1XyZrlPxNE3f0z5Vw7Tp2quudA83EraOwRmUFo+gm3HvLKftd3mdJRAUiKECGW9
	 1qoAsWhamxxbB3WISMrorXU+XB4GJ6yBzV/wITcPLgQ3LoxHIugEFtrcoOXjobICZooA3
	 4BIyxoCgd3fks4QvRnClvRBnbI5SKcTRuYBTbsk6YjA88KoEMGlVMfPM82Ysy265mVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EA2606A32C
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55abbe80d3so323080966b.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089046; x=1797693846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=TtBKKLvA43KqyW652WD6IBWqZBVvTG3f8bL0+TPi9+/Acyqp9hvK/4dbMLokee0pS3
         3ZUnc9C+8zhzzx2sv9rka/dIOHa12cOoI2JEwbTnzrIl1EbQBVJMvFih7QDj/NUgJVzH
         Y/uzXY/bmfHUYOwjwlaKBYTYhj/bvaSztcQDZfhZYG4dM/7OtpbEzm63YYGzEp6CaS+F
         7dKatRakRgd9q1+UbEImB4ACbDA4Kgx/eUu5BNmivMvhUR2mn2aywlQ3gnW2BWVavjOq
         Qg7HQ4jz4tgGK7wQak+A2osDNU0n6gUVM1wXUIRzyKedKIrouLoKxXTYfHAYlLidG3qQ
         2OUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089046; x=1797693846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=uIYc38442bncywfYG2jjj/s/IdHebsEmaPKcBbpFOzewN+oXy5WZn9dge7XSw/nrWx
         +gp82pyyKJY70xm375HUoVr5OaznxRshUurrFGWLEvqZJW3YCKfOSj3YYbkqUYe7/TEI
         fr4zu6BSyS0NPY6kBi+T3c+KY49rG80q/uoeJtH4aF7PJhtGlAeAu+j5p/1+V4SIkoEb
         AXQ0iD/hhfqo7ugRodicsr5UL5VI7Iis/pmNW8AVH2RF9tVPr4xpoOKsfIcYaQt5sncw
         HZ1mir7prjB79EgO9Y4Hb39YoUr+mVy929vKmdxk+Q0037I9qJ9o3ZVI3qj6H+OGE0HY
         oL+A==
X-Forwarded-Encrypted: i=1; AL+hErFBDGkdRGyrUNALxzy3JrCdLtFonclFuHdqDo5nFKa//kCrpK3Oya8x9torNsbBIVRLNv6QkNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5BEQhHKlFF+0C5zD7ZYlWcecrQnw0ZnSU1hXoxxKBJLVv2ESA
	fn7qZSjbl2qVzIFIPxQpDsfIfg/3o2gzN1xpywXgMQdRoKJTz+/gAihrX7p8TP3IJA==
X-Gm-Gg: AZFdTZcnWw4OWLwcMnxr8DcgExsWUK1pB/mVTruHSnoiUCsAmEUsC88hk+Cyhhl7Ey+
	pVu/Oglzpi4Zb14PqvPiays2VqVLmGBnRfqUHreICfBcPVKV+5qQHf2I7EmgBsgGgUM6L1XrP1+
	y3e2G2Fy1DRCHUTn6RLpjHkhPEG6rslbaTIe9f8jMfAkqDks9afiE1kXURWDNJW72dVvw+cEATn
	YTcW7zRbiL7cEGpXq4zLXt4G3l3p35XMNYz0tJkGeKSX/HZMZyY4EFdol1oYDo/IiKblgf55zD0
	zur/JtajeuygqN8oxd2Nm9a1prveuT2JRUuMB144zkZRAyDghXauBImNJGnvIdy3qy+CyDal7FC
	X47wExB0r9atbHDTfnrogVTD6zGw5BQEEBoFxJ+ejICTLms9s4aG31/SP1Ybd+MYcacoP7Pr3cA
	H+178lGQtBu7ML6WGQwrKtMTznaCpWAPS705cPBStrOa8Oy8X8l5q+XJTggW8o1dcqLTb5DSa0z
	ZPYgdrCGIWxGcDTTUbUr3BV3+TbASFzgIlaVGI542UgLkR5dcnPpNbctxJZXrMlSieshONAciNS
	xWIKPwZG3yJlOuyqoMYaCrSiIJ6HZKylrfCEoTIwz/C8rmrMceCqB8XwkcquvyBTSCVeTvB9XO2
	CiZBJsQeDJnVGpu7SYm3En/K/W0Ko2vCcThEwg0sD8vxuK5nAcou863U339K3gNCz0jJCj5HiWD
	sSekBt6tNo5m3+QOkJd/kuI5KVjCo8fX2dL7W53B9cc+6QNsxAgBKWMYvxgoL1+21sdsQ1VqCkU
	TvFVxVAPgc87A4mWtloap/j/VCp7ecx3OvOOKM2dOsdsWmEbrKxMJ0UvLC9nBqqKD/IoovFZU1j
	M28wZTtJy3mP9Qg/nr2UkFZ4g7ZPXqIcOu5hQnk+JP4=
X-Received: by 2002:a17:906:7315:b0:c55:4376:f908 with SMTP id a640c23a62f3a-c55eddb612amr113166466b.27.1797089046553;
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09931a6sm203716666b.39.2026.12.12.07.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sat, 12 Dec 2026 16:24:05 +0100
Message-ID: <20261212152405.1188163-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359860.3146.12572744025587000630@kernel.org>
References: <20261129144319.1489366-3-julius@bairaktaris.de> <179605359860.3146.12572744025587000630@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:38 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the second ppp_disconnect_channel() caller wait for the first one
> to finish the list removal and the grace period?

Yes, and "ppp: serialize channel operations with unregister" does that:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

PPPIOCDISCONN runs under chan_sem there, and ppp_unregister_channel()
takes chan_sem before its own ppp_disconnect_channel(), so pppoe_release(),
pppoe_unbind_sock_work() and pppoe_flush_dev() return from
pppox_unbind_sock() only after the channel is off ppp->channels and the
grace period has passed. This series depends on that patch, as its cover
letter says.

Julius
