Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546059;
	b=tOOQj5CVX0cbJ973TiNSnEZA8GNzthzxYou60bbQvygMrr5Y1AKebA7SsRD7CgqpKthb
	 zdUXwSIgXuT8KcKO1d1QMDp8rSA5gPkNCNYhmjPlLwQKymvlLaziIlTJxb24GjuzzjzCF
	 KWXbhRPf57NeyQSwb7rgJPgfVJAGIXhdbHSKr51k80930btPpQnepGLszaJ79tgKnJo4B
	 BP16SLSO3s5YS+URrfGoM/uNL6ry34KXl6rYkGhZ/fxPPYZBH0v5EjM7w1TPNxBXBK00m
	 Z4tCzEkjprGnwL/nVPSFcnxEbECx7femv+3Vu5Yt52cBApOe25vBcyVqZI73HS2/TXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+90DBDBwYQrc/bzqQcJCK6nWOpN6WfTkDJsTTctd35E=;
	b=3E11IruDmknYhXy1ohk20kdOezpHSlyGaX1hipDa5nns8aQF/lPhR/caYHMsRrg3Eg93
	 5SWD4cAll9JmR3yxyDUbAb+JoT/iOampKZCAefNsukvYIKTKNHOZyA+2gizlEcxTm9Z1J
	 8mPpGXgWA8uTkOOm9cYiTJainD7pNrzgJJgVc4Cw4+uxlrPv7sHSfJu3tXNQgLxpws68M
	 NYViFCSiiT6tk1t+SeTJdMp/AeFoj5VWDWWfOAGw9Fs52dyp38OK68ZWXQsGgkHsgf2RD
	 bYxFJViDaX8G1z3aOuAuJQ/H6Amp7kTDQEeqU84S6pQg/Hie75Pq2pVhdhU1JD/KZwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="X9HOSMX/";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D96606A321
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X9HOSMX/
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5235be7be9so349583166b.2
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 00:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796546057; x=1797150857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+90DBDBwYQrc/bzqQcJCK6nWOpN6WfTkDJsTTctd35E=;
        b=X9HOSMX/DgwhYhD1RH9VBQfN0sa4eQ6Qv4cLSPk+8McPrfFnItRLIOayqxK36OeWKW
         FKU1QZe0xrYEP0mDI9zqMTzSc4ePUc0dH80xDRBuSqdXKcmJ1ys5BaK/3mBH4CJoXNI5
         AMw3GKyTrE+16eAwZu+CcZ1fkketolLONURp76a6E1tNPASOw2WteKlg39BkMcKEze0X
         1mug29TmnSvBgadYVZy3OUGdqmfoylAVDj8ceOgqECSp95HFDS0z6ld90qh4M5IWsuyT
         HZYoqwqkus818UwqfCT4mZk742ifK3xBY64GhJPozcDIwXcsJ1GfNDg76qeKPEQWfrdQ
         pjvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546057; x=1797150857;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+90DBDBwYQrc/bzqQcJCK6nWOpN6WfTkDJsTTctd35E=;
        b=S8zpUO8eNvYarjRXx+xxeOXlWtEIvwnsA2lHqzmJYcgzlWIyiKF4iQFtmbt+kirKkC
         MXCQMRK1FKUkuYw96T3CAxr4I1SOPQeVdVMwJCchcOF0ZZuOA7zmmXieGRp07iKnzvNP
         szw3YpeAJoiPjDdWHVffl81cYAILrSqYHBONWJH9t7reN8ugv0jT8fB3UfZpdEwAHsPq
         pzHRmxTW8r4Sa/2ZBoJpNXVacgzw/ucaF6m+VGLY/WeKIbb/gV/ExI0tyy8XoyXTUAZu
         Qce/Fxk7JfWyzB3xBh8Go4p+Q19DB39riNmGb4YrbQgQrf3Y4M7SUD1UwegPt9WA0bsW
         GgmQ==
X-Forwarded-Encrypted: i=1; AL+hErGmHewbj5cdDFvrkKL87HH5Gc8vbN1t+9uBhG6MYBNFQGuToJ4R2+cdV60LN3b2EDA72LBQ530=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MajF73xgJ38fvZybVCWPdZ2h7yd1sBNhoSg8s07CPfU7+xeQ4
	JWDF2pPFJJTsiT4cwofXD3WiRbtFlBV14ck12o11wFmQqJqO34ezQNUcdgkIJwfjZg==
X-Gm-Gg: AZFdTZcmcAX3uBhVly+ZdYkEzYs53vTqYwbl9ciiwEQyutQ1jBAsBoeqYc9r9QYAY1g
	vtHPvFtUZncM/4i0Peb33xQZcqkn4J+PbkC3ufIgZtDqeSn82ORXZvpsXrpdP05EjDEtuqLSzUj
	FNTg2iE3TJlZQbnboSTq3oapFGmWSMwzOdzRlAbHV66BrIVe5kL9VtCwoADNo34KhIQFMtB3TG5
	ehOTlm0gzJiAeYVD59zKJ2TcsTIFu3T6rTBqMGaiyCaLOY2Sp5vKzk19j1Lpzc2uTBLcyqbXO1p
	IkrScf0uYCnaU9JC8FJ/u2HpLUlq8Z+ji+qsySlKcmWvudvK4/Yg6YM60eHiZlXsZW5fv2nvj73
	0ARu1gpIbzGITa4Y0HFbgljFW51grZmgogvsbQYxzRqgSkvzNm60/EkTalOJgwHoU9df96qaRwu
	S3oO1KfD+yignzd1oGnVcbtMXejKnZJv8Cm3ni8xVihQ/X0Zw2+hu7IefziTaFGeG94wiINVVyP
	j4mZ961fG5NC8S+OWUwzPQmkpWfs8l15N2j0VHXcXod5bZdkYErSD/+eUBtFjv6hNF6reAZXzwg
	2Vmdx52aQAiFJ5utabnt38dbi+gTZE0ySlZ2JmV7p3h7IVJ/H7ixsOCLrHBNw5ic0reqEYEV5+I
	FhtTYtkY00+MTuSLsGNWYOWerg0fmvVLWcppWUNKGOMchikkjaRppvXid3M8An1STzUfuS85kjG
	wXK9dvPfJG2aUYQIEgu0ZByW+vnYxqKUkuGBLzAnl7A+VRymlYwBNhPTxoy25nNblivcfALYp8X
	V+13F3ahJN9hRly3gJsOXr30pUwEe6/5YTsqw091TyptriFBnv65+FtGYgG5D6PoW4MJ9rNIULV
	5vb7FRAxgRBkp/2B6N5yTLk2BVJye8sMVBR7nlyW34+k
X-Received: by 2002:a17:907:868f:b0:c55:4945:37e4 with SMTP id a640c23a62f3a-c5549453a53mr78779166b.32.1796546057485;
        Sun, 06 Dec 2026 00:34:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b40066fsm329236366b.55.2026.12.06.00.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:34:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	paweldembicki@gmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sun,  6 Dec 2026 09:34:14 +0100
Message-ID: <20261206083415.1894373-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.102ceb782eaf0@google.com>
References: <20261128185520.852955-1-julius@bairaktaris.de> <willemb.102ceb782eaf0@google.com>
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

willemb@google.com wrote:
> The rollback added here is incomplete: it tears down ports 0..(port - 1) and
> frees ctx->vlans nodes in software, but never unwinds the ports that already
> succeeded inside dsa_switch_tag_8021q_vlan_add() during the failing port's
> own dsa_port_tag_8021q_vlan_add() notification.

v2 makes dsa_switch_tag_8021q_vlan_add() delete the VLAN from the ports
of the switch it already programmed when a later port fails. It is a
patch of its own, because a failed bridge join leaves the same partial
add:
https://lore.kernel.org/netdev/20261206083139.1730290-1-julius@bairaktaris.de/

> if the administrator later retries switching to ocelot-8021q and succeeds,
> felix_tag_8021q_vlan_add() inserts duplicate filters with identical id.cookie

With that patch, felix_tag_8021q_vlan_del() removes the user port's
filters when the CPU port's add fails, so a later successful change
installs them once.

> err_free only unlinks and kfree()s each struct dsa_tag_8021q_vlan from
> ctx->vlans without calling ds->ops->tag_8021q_vlan_del()

The rollback now deletes those entries through the driver; err_free
frees only what the rollback could not delete.

Julius
