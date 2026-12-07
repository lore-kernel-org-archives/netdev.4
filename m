Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640008;
	b=kyHw02cYCgeOJZHSa0qxHtMt9UoLMkLyOeqAtYG8QPRWNsnMDx8NtMCYEPivMHvA3iOK
	 fS2NZUbADI+bFDdd4BXONLVYmTDDfAr8Cs1+N+kmFrVcRQpK//N8kDG75+fexzUfS6iB6
	 2zk67caXHuSu6bGKbCRMe+DNRWrTCZRpzTnhxjz7rViNkqhTduiQfS9Gzx0UdSqJohbuV
	 lSqV+KbC3RChjz8y9CwJdFmgb0Ky0CrH1VFgKIsOxXSzWtE7fqcTrKvylKBCEjehJDzXA
	 cmPe2x9vrZimhZ1FF+Z7oIJBul0vuzxnJ12GbejjrYt+PzapBDK9zBpQEqGJuH/wxCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZlHJS7F1zVCLii8/Ssc1F5wqdDfcF4WEQxCAZHRNijY=;
	b=yeZOMuw/xpg6tmqOE8Re1nE+JsbIoHJ7VraeS/07SUBG3BUfEul1pzv9q7QpReMhyVVc
	 LO+HdQJRTKuHMZQNkPPqa57qQHNqet59Po3+ccyyYF0w+lUou/LOOKDTC+6fRPjLXugwx
	 5EMxd8dZnXDhKQXgoKHdbVHeQdsa3NNOaYTugr7+nmyR23wG1L5HzxlkggF6wbtxQMxDb
	 peWBJyf5pZh9yagGYrfh3LykJd2rr5VfSkzLHUIlwXZR47Q/AFKgOBiwbZEKLtjSuMtNs
	 8hIAOj6XIc2L3FcS/QY2/v6GFclNqI0yY+TFj/oLb4xCxGi+ehiJxUKFnfB9thu4stg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=a5TSz+UG;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0E6606A33B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB0E6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=a5TSz+UG
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5545be0390so2747366b.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796640006; x=1797244806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZlHJS7F1zVCLii8/Ssc1F5wqdDfcF4WEQxCAZHRNijY=;
        b=a5TSz+UGZB7DXinBrwTqPFkvJ33fBurOnxXdI2PQ595uhGBUbKAY+1c4yVWX8UUsqO
         lmSYOjLdKXzT9VKI0rDnz07lP0F+CazGTtdTDfc2zaSepvM+08zpEQWQNIccyL8Bddc2
         eK56H4CCMKjFUiDEoFYn3P0QwJOnEmgldbLP8jsAsQD1WOvA7nECbvVKJ+MzURwn4Ox+
         TaA3qgsV3Q2GrTyemfdmw8QR3ZVt65yzxqErs9MNBMSHWSa5HE0tfsMbYCqTmxrZeV6f
         Etny4mLwMSPib+FUZgjxdxy4WtW+WluEvoAJvV6BBI7w7ch7j6fQkI7Ts+AisCx8LnMZ
         Yb6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640006; x=1797244806;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZlHJS7F1zVCLii8/Ssc1F5wqdDfcF4WEQxCAZHRNijY=;
        b=XlZ+sr9rZwYL54xePnnehWHrBxHDq19RUqzIeTGxsvY3RBx9AToCknjiVygle5b77u
         CcsJ2WMywpzq6QKCfuIQqJZQKU9EwbFdhFF3h6z/jQOjNXWn20UYosL5wjBpd60tYvKy
         Vm6qfCVTkUQuwMZvqpjkedDhlGqxIfJiFJs/olNlNw4Vw4FNtNPImiI+jthVuFDhu5cE
         A6Lcq8dKDDvhWPkQM9eI/14M/ICJ704dl499JOGAZOYaXP1pfxchlllTWA4qtZYm3FcU
         7lbzRZnR3jNrvCrq57DwmusGMXJ0Yy4OmcQvdViOPzC/De7MoWJacJq3yOQM2gTisu3W
         ul6A==
X-Gm-Message-State: APuU4Z/3pIVya8OytJH5PR4V3S92iEOsoXU60b07UwXkejaGREK3EwsK
	RgOnawkX2zfE1w9dc+t+Yak3T1G/gQ/7bQg2gXrlqrWCvYzQ9iEYPQDm9lyv/YoDHQ==
X-Gm-Gg: AZFdTZd1LnAktS9TWpe5cPAhep+ln3ol0mEkdUzb7/kv/KjwnKFZd6nipbdIYqZZAil
	uoBaK20AM0IpQQQDdRxEISx7pBSVxv2eXCKB8p3Q7187fqY/ESMt1Zy2maK0Sv4WPYCiXJp+lI7
	HMorW4ABjgDNGMuWl+6SzUok0FFa47+6tJobpsxouEglaz9DimCsMdptdqa4pf0QilzbqxxJ2oP
	twp8vfCI4i6PcyYCwi54kiIsz3u7LzF4RzyZkBWa9E/k1BKZ9qoK9of5hoCaBy3vfOoD1UneKsx
	IDfbt+BMDnAbmnl6QxrbKAXZq2+RTGqeZV4Sb+nEFhDkKTBqIC8R/BUuShDkJrXHIsJPdRkc6o3
	ZQrLlP5cff0I/miPPp2tp4jgnOTmbIdE9KdHjE3Q5OtYAsBgDeDGOdGNhp1T1QoHVKjE2rWt7JL
	yBv22Xva51305evAdbpy8fScu9Dzf9y7GFA6sESTWukhn+vQLQV05yDrdg+tVOAowX78MTzcVpw
	QfdwD7i9r+OLUwAEzpFQ7GRsIFMBbyhhJ0FJdhUuhAprncd8v+iI2Yq+/NDPvxgMgqMDyXy7986
	tOJGMwJ36+grwgfo/O5Qkeu9wtVYf5/1/EqbIBVFDFR+A8apEEB5pD90QmFJhhs7a5WuU7F3hAC
	gUd+SiDqoYr2wv62J4aUokMYffFAt1XKjdxYCzWWk8e3UPnW6wmsEHLWj2DnmBQ/W3Hoj0gh4Lt
	qDX7e4Jv2C1yK5NjGtIzsnKHMYhAc920EHiVU3gC3LyxHOrxf9x+4iOmludpE2ax61MorLlArjm
	/VJlfYBcwO+9iNjcoX3MkmwtYpoEIYiIyAh97BruKlzz90kfqzb+Z8fruQ8yRQZ0/9Xa9f++Sri
	mvFKH+RwzzKu
X-Received: by 2002:a17:907:7b82:b0:c55:4d0a:cec8 with SMTP id a640c23a62f3a-c554d0ad1f3mr210169366b.1.1796640006287;
        Mon, 07 Dec 2026 02:40:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm415265966b.30.2026.12.07.02.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:40:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: mmyangfl@gmail.com
Cc: netdev@vger.kernel.org,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: Re: [PATCH net-next v6 6/7] net: dsa: destroy the bridge port before the leave on join rollback
Date: Mon,  7 Dec 2026 11:40:06 +0100
Message-ID: <20261207104006.3783826-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-7-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com> <20261207022358.37700-7-mmyangfl@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 10:23:55AM +0800, David Yang wrote:
> +	dsa_port_bridge_destroy(dp, br);
> +	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);

Looks right to me, this is the same order dsa_port_bridge_leave() uses.

The leave path also calls dsa_port_switchdev_unsync_attrs() after the
broadcast, which the rollback still doesn't. So if the join fails in
dsa_port_switchdev_sync_attrs() after the flags or STP state were
already applied, the port ends up standalone but still learning and
in the bridge's STP state. That can be a separate patch on top though.

I'll drop my 6/7, which did the same reordering, in favour of this one.

Reviewed-by: Julius Bairaktaris <julius@bairaktaris.de>
