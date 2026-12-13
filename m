Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162537;
	b=3YQI4XZZ3FFi9Mx+Qj9PYRk8Hq98lUTJ4rsHmVw2PfvVCiKKUcfwh2HNEwrA12OCGHcZ
	 XYkDYDkS/fA16+ralNvkU7g4U2EuyAuAxjqKq2VJ88iCIcyk48wE3zlVjY4ObLjc6CrOg
	 KTr+yXSLI4tI1g1R+hcTA61zumEvtmbOSW71nFO9hGagHfNpqqhZOp3kq1Q+02uK+WgFD
	 bb+1r82K41TN+/9Zkdih8w+kue8wrS2q8Xkk7lYbyM1+JawP9/0vdRIfAMyqf5U4xoiu1
	 Y7ukAYLykrXeGqh+N/BnJg7LA2Bkv6qPX4havDktldv5v58pboKaAqGfZkVNXOUclQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162537;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xi96o2Z0PGupKtONH8L9Ve83D44QLN5KiJLIXXMec10=;
	b=ub5XwlnLYBnnQKX+8CC9BAUDOeXmC0wE0hYDGIn4O0av316towhMTEUkpJfO2LxHYPbU
	 oFr8WPYbaiZCqGdjljaxQ8cuTEB3FbEVp4NUIwlRePS8kx5kFbiJVpO7LhWtiNz3t5ytH
	 Ak2hivg3yYGqlBj3uSOQEC2E8X6Q3Zd5JjoZUi8i/kSoJuT3/RZIbVlEHIPGCb2pqVw0g
	 CrfO5IPxjnxJlAIssj527IPzJK6JNcVUIHqgNl+nGIzhCGZOHaLtVJ5eVBw+asHtFx7Wi
	 7qmfQtv+AQqaYcEeq8sCl4OIeLW8RAVbF6rNY3WpuBvvU/6cDaY07mCH3Loeye77rZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=K3O6EnRC;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80CAA606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 11:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80CAA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=K3O6EnRC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797162531; bh=Xi96o2Z0PGupKtONH8L9Ve83D44QLN5KiJLIXXMec10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K3O6EnRCwzFD6opDVHihI1QlMxNmY9Oi+zwYuMFFJkphQp2HGu6daWut5p2gTdXhl
	 OcSd9aM0iIG38dq1gdCb2rJ2N3N/yFMWLdFoDojIq2NIZP8j/VVFPWnQ9lXf65PYo8
	 jVsOuzQbDoNB/JeN1e5O0HggRIV5j8ixwVXJT/D8=
Received: from time-VMware-Virtual-Platform.localdomain ([121.231.158.254])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id C313AA76; Sun, 13 Dec 2026 19:48:49 +0800
X-QQ-mid: xmsmtpt1797162529t0rl4bvsj
Message-ID: <tencent_43BF9126E105C43B7B8DDBED9CF1AE70ED06@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgnZyld224K9B/irfZizyaXkOtOJWoFR16LWJHZoq2md/ymPy1rL
	 srfkqas9nmJbFIduhfLgE+gdFYiXjrKqLbTjfUo6cUrXGvlSWuwMxFnHhhj5UTbOdzewpA53GBnD
	 5frjyDvxgEHNv8U5FeFqFUYxkspBvrYoQxpc3d4Nu63zRk8kw3o+yszcg/h1uD4dPC6f569S0di2
	 hc5FxE7H62yv82gsu7YNREl0yMJ/va/ct1fe3ODf7RV62nh6qCZVfaTS02bhceoypVHjG66iTQmP
	 sbVNLWbG1zs3mUNTptKBbyGNV6PToLzELH4NBam3cnbbt7g2zZZu9N6VtOaMZuG0bX2qQpN0TR7Z
	 yO6YxamlMbOPsmuZR7HCELYLJlfLQUy5buPwP0wq6e9DuYaE0FidUW4tFteyv6M6WNeHGgDS39En
	 8BO01G7ENsAgyQgTgLHu7kE5O5FIu6Faz+piehpcOkuGqcapmrks3y3cYcEp1rdOrLneb9ZwmFOP
	 ht6Qn8AtCWhU60KV0fNMxU7a2JwwbeZoO5YhHVZt7aZ6QChDj+OXYXIskpCM4vyebAOTiYo7QQ6y
	 +2WcS/HEZQvhxIF11KJGC3Qz0GU6Gn0AiEtLjRKH2bp1zGcronpqPibFcMauMEvofwv9Bs7MEjAw
	 c/5GMuUZxlHtoZIogUVHOm5VJ54GIQpuRqUYDs/TeJiB3gQmSXvrrYIXG7YJgZMK2jlL04FAYKx2
	 u+x3NF9OJNFveBZjmNqb6RPvAbcOCrJWHGny5iDof3i82rZLP8s77HR/GQjniJgG745l9TW/o57i
	 YV2lmzjl5edVogl0cyGx9WqEhKpSs8+JqNqSAPuBgmayyVjgoyV7/2ClJWvjIbx8SKU5z9tztMov
	 dAfhmiKdejotYzGkZf9JlGqfpO/shWgCAqTcWRNnaEDs/2JuD3GIzRGzgVY8w/oQ0G3+Vk2KiJtJ
	 kcEFV7uSS5fj3yZfrKtAfRfCzrDGI3bmPKR6hNjeDBH8/BQA3Tz0trMwcqUXF+h9btRhHZzJ/zSZ
	 VK6TUYMqiA2J61/kdwmoWB7RpVN1c=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Dai Wenjie <3596417740@qq.com>
To: netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>
Subject: Re: [PATCH net v2] ipv6: reject datagrams that leave no room past the fragment header
Date: Sun, 13 Dec 2026 19:48:48 +0800
X-OQ-MSGID: <20261213114848.4066-1-3596417740@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
References: <tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

heads-up on an overlap I only spotted now. bo cao's series

  [PATCH net v4] ipv6: fix dead half of the MTU guard in __ip6_append_data()

rejects mtu < reserved_headerlen + sizeof(struct frag_hdr) + 8 whenever the
datagram has to be fragmented. For mtu - fragheaderlen in [8,15] that test
is also true, so it covers the window this patch is about as well.

This patch is narrower: it leaves datagrams that fit within mtu alone and
only rejects when the clamp would leave no room. The two do not conflict
textually, but if that series lands first this one becomes redundant.

Happy to defer to it, or to rebase and keep only what it does not cover,
whichever the maintainers prefer.

Thanks,
Dai Wenjie

