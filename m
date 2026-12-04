Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368646;
	b=Rxby0tLRORw6nETy/35PENUJPo3lIjDzD8GL8us3gB4xh9VlkOKdzBgjWVdgBrEYplI/
	 M9OKVz9/sdwEYo9dVqt1hAcNJCXGZ9TlNattvFNJZ828YaxxJ3KQHVMfQsrVfBHjB9nVu
	 Z2CAzAhvClDrCo76az1EIpKkR2jDK0vk65X6IKUGy7MUrlhqrKjHaB7Xyl8oWxkH/DpDl
	 n2sFjIXF6/KN9xPkLCBj9HW+kDRf259SK1tNDeJBflEzMNHle4nM5ShANYSTv7c+BA5cK
	 TJYp4oyrGxtxSVHMJrJlvr0JLPtBAo341NQlHNcu3dBcDQHRozqc5URIGwD0JN3v4bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ruqNzVlhLmX1wwe5m1NYnIBb3sV/vpq2BimmJOVHmk4=;
	b=qZxFeHxTYls/lqiPVcagVUedXLXV63Gz4dHwXf/bq+B7e+133Gyn888T7U3w10Fuuz3c
	 QZEsow6e0Vr3RxirlAgFVbAMDZROJxalw9MuGckVL9/7ORrEqpm4vXYUV/wfqZukMebPO
	 4mJF/hJ3DM+zTnlCzkIEQYx28t5C1iyDvXU7Svn/TUpzzeSI1NjE+eupCTrEbpPUZf0u4
	 4LI5Ar08aIC5vHzvcNHgr81nvEpm7xtt4G0FGBRtKarE3d/uGwQKLcbVA+aznYCMIvRWo
	 OjvAiwEMp6w67olDT5+myVHZwjdH29DE6iLV9wW1AUtQAxVi9B9vfFG11cU4en2UW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=STiWGozs;
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82703606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82703606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=STiWGozs
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1175465c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796368644; x=1796973444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ruqNzVlhLmX1wwe5m1NYnIBb3sV/vpq2BimmJOVHmk4=;
        b=STiWGozsn23WP5orNtoh2M1WqXTt+amU2PPbZP4fiaxR3JEFxyVlNAZsWCMpK1Xj7E
         Ajo3waEuumQajFB6F5Cnwnf+a5aR9ZjW6Z0mWGGrr1PYh3pPFtEm11i4W70QViRxI+/4
         Gsdp0QZSArPlzpXEwXzLoOh5iFHsMazu4N/ByIuBCRGu4x1QmbBqsBaC3iR7lGajFJgP
         q92dXSjrhppDyUMVANqihS4CSXRlaubbIOFkB6jFxB2OrJAfIfAuA+jmBfQvh2te9jHC
         pYzdALfq8JxvT1Y9nhCZKc8Pl3r9f/3AwWbmMJFpvIYbL07Ketq+YG6VQKS/T05ah8k5
         I+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368644; x=1796973444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ruqNzVlhLmX1wwe5m1NYnIBb3sV/vpq2BimmJOVHmk4=;
        b=sFkyR99+XB4UHxAbgV2EL5xUAbyQTTLgF8N9bWo8FWHITFN0VCyYuw4dryFMJfI8Um
         XP8ErxtGJ40a7vawGbK8nuoY4yBdl3CEfQsUb9kL1Nj/iP/vt2KCFsiUks/+yzMpMDx/
         XizQ05yqUb/J5sTVbF5qvXzwClXK8CVF+zz4i8+tSfkvz6vUyZu7rl54B25/gHcS0ph+
         2b4rWzm9Z+Z+T0pftFOH5Hvvgv8/4e6UDxhAHELkzBBUM/sR9rOhMfKzVIN6l6gl2DnU
         mXqxeuYSmWqBTgBcqUWalnqrLLUa95pWYoFBRX9QkdMtRLlJE13s3GIqIsOlp4m8bLll
         XMaA==
X-Forwarded-Encrypted: i=1; AL+hErHzKaYSzb7W/GtcWrjfwpJZQ263BgnfMgmAd/ISTBDkZRZNQxmP+hCyMPVvu6J3VknEzP3W0t4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9i97Fy1J/nKcI8DIZMVOfQePAwIv+83KrUl/rO7YctSlp9kKQO
	3XCIXYGkA43uXhP1Sl0al9CTjZA3H7J2JT6HdvmccgiV4S9CCukAQxpDP/Bvql1nt+uKK4L0nDX
	Fme0ieQNZJfJ+hw32HxsvKIIoRKq2P8GfvzxZ8hgz4G9w9fRLuOrJ
X-Gm-Gg: AZFdTZcsMm9CoW62zJ5awVezuyCc6xhAs9ku+C6Xu6no94M7SbWlEL9TjxqIcy+CPzQ
	exDQ0Z2qoDeqUDGwmMKunelcYgl7utPtAs35NjUlfpaD/4sWZ9U6Wmm2PkKMeuvM08KKJcfuAOH
	Vl+uKihTkihIkmaFuB7wj7lFJcIj0N8UFI2xg/VPgrLig2roRRW/OIhUTNgNxv+5laQaFdo4HUx
	bpvxGtsO3MHodfUQDdpF0LDQG/dmfYkTokkdQsw/yhCn+YJcDWz1zwVrzIkfdfkiN/FZ9cLH/O7
	HdOI+9P1KHsuXZ0Z4swOLGxHjpZlO/Rf8aWvygGxLhUASUc0ckulpooYE9UP1b8T116YdF/EZ06
	EJE8OCN01lXWOKYnO/vlZOKjrf3Y=
X-Received: by 2002:a05:7301:2396:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-3875219894cmr1650672eec.17.1796368644460;
        Thu, 03 Dec 2026 23:17:24 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-387521da4f9sm207544eec.17.2026.12.03.23.17.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:17:24 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Stephen Hemminger <stephen@networkplumber.org>
Cc: David Ahern <dsahern@kernel.org>,
	netdev@vger.kernel.org
Subject: Re: [PATCH iproute2] lib, ip, tc, arpd: refuse out-of-range parsed values
Date: Thu,  3 Dec 2026 23:17:23 -0800
Message-ID: <b15e562b-8c88-4647-8fdd-d3bb562816d2@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201225450.6ced9d63@phoenix.local>
References: <690d7a60-d4d8-473e-84a2-31bfbd74ec01@mid.andrii.net> <20261201225450.6ced9d63@phoenix.local>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Stephen Hemminger wrote:
> This is iproute2 next material and arpd has been removed.
>
> This needs to be split into much smaller patches for human review.

Agreed on both. v2 follows as 9 patches against iproute2-next,
without arpd.

Andrii Tereshchenko
