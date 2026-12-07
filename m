Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796639689;
	b=ImUpk7K0DOqj90SdJzF4i/XLtgnhYB0L71EPZW0sUSW/GO43SDOYt6VYmLHVgnF9rOKj
	 yP2MrxjEsedeFEXIH6yddNE1ihDez9M8QoXCQEzF/Iyta4OUaYiRzjp9yu/izJzC9WBfK
	 keTKEwMUkL4cs10I84Me+cMtBI/PB46R1GsULd1mVa/UPd83kkPgTF00/k2QiBo8Oag/k
	 Cdd649Wseh2Q8Abf4ZlqCiGP8y7bVL3srP6Wxwg5VgAsFD6DpxRoLFeNs0G+/sPqVdnVh
	 M7DpBteO9Zo5nFIbAnq3OQ9qj9s/tPLqWJGvnoJbXKKTnQXfW2keT5Y/catVt8UNS4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
	b=JQAJF9nHEOjMY0H2rdSoJQDMkqDbew5cL09WhdIFzkJ3L7CxQIVO6S4NzI8Hap+U8G3P
	 DICngnGBOhmwJmRL8FLVR5ka5xp1PMfwgQeRQELcXwXCVGsq8UYQKKaTRgCg+jqHENE7B
	 09deVPfhVA2ydvTgK05TE0edqWhG7XSaLmDT4+divI5R89linPTkH17nCCOkHjLcDd5U5
	 GQDTIDQQAU00YdtmUY3vfmRaBiZUNCS9cS0DbYDe9DDzcUcRjyjX6GrUePZIPwLr5HXxj
	 AoL/MvxNe9KwEh/iMvPxxdLnhPskFKX/wnUe0J6+5W0/IDFkJVhYFQB2kGMVTTciMGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEdGGYUt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D21606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 10:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D21606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEdGGYUt
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so4735278a12.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 02:34:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796639687; cv=none;
        d=google.com; s=arc-20260327;
        b=LtXbaPC3uZjiPQaDFiEJ/dthRlEnC7GDhP3XsIYzYBucppHGzXduDEuLzbensDDPJc
         ceokQUD4QxsURZYJeSERirh9IckPbvUZwOmEQ19s23b/4ItBcm0s3llnaPa1jf35dYGf
         H+yvvaKs093dNe6+FB58XS29+GpaUY/KbaFACM3WwI/2u4tLhoNuHzN8c+3xDawSlgCw
         lLFC/oNv/YdzdtDYtJued7Wy8qU/UR88GZ04FHpAAikW64DlYUDqNSk2fVWNkbMZ9d9b
         neht86xKA/QIOfzM1Fh1jCpx+zcA8jtIOThlC/wS8ud9fWmkD6ZOU88xWQqx7I/nOG6a
         LiOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
        fh=F50T1qcMaLIubMV5cMFYfs8DkDhGAFit4BlidLEC5Z0=;
        b=RNDC/JtgSaIqDBHHhIBRaa775mmq/xyfa2fsMUhhDgdVmBlxxB9Ze7bV/bw8IE7q2s
         DXfY6KF9sVNyiux/i6k5UuiGfbJh+klWlxBHFaINH+3e34EZt5bfhxItaKoFWw/AVrxB
         cdDTyqwWGtHyWZs198symUu6CWXvVjPDGqAUP+su+S721jkTeDpCub8r6Cn1exn9qUzK
         KeMq+pCb79HULQu5fJAWMKcBYxbzixG2rJo6zsjuIbn5As5iNClM9425saAFOQKQAcgM
         AgNkGcVSIsNzDZNwBtUi9sasmrE9EswECfVmPpJ9VTOTQ9V37GfWe90f9V9A9fqmW+lb
         DSag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639687; x=1797244487; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
        b=aEdGGYUtIBIt/sbBEYrdA0qDGHYAwY0HeQB1//ACPNNKGqdI9WpnK5PG6Lc/8xWGNz
         mWxfFjBzjVFKxF20coaU+pIFaqj/KA7yHUnoC2BiwitYHHhZnXsWBxNcue2AjiPswYql
         sYXUKmfedZhssJ72mkIIWnW9QROGqdOdxle8qFPBBWChR+D63CYlbtJTLXbJ55q1iy9O
         MU9z0rk163iIHQz9y/DlcgCoo6r6lz8ippQwfN2O8AzXcr7lRNbkE2pj/0YilP/YJ2jO
         UF8yzWYpCBPgL7CIWZkNYaBuY333hCubBnin0xwqT7xNSrVmwJ0EgibrmyVr7xK/QbqZ
         IoLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639687; x=1797244487;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KyaX0DoPvDrXHE2I17tjGRS0U0NcF1qwIHkY6rceKYA=;
        b=BtjIg1qvakX22vwKTH1q8gYyy52HQuUvH6cul0MDtgGrsfFAChIv4ZYH/lNw7tJzvQ
         B6+H6z9nUsrLepRfw+dK4cd6PuUEo1bCWLFXQUCG+Mnzou4PjgI6yy54cb1IosjHHZnx
         7gQ3BiWH5X/NH/egjSyud2HMZqA45woxVz4eWQRGrLJK960RDR6LIAK7aaaTiMZg1xVz
         D31jJz02hvKKMJzrO1WKf1Gm/6fRElj0HSTC4DO/svnILPhuMPmTEgUmET1OPrkOW32w
         2O4il5NdREXCS8gpn0dP5Jx78JZSQdz9oL79BbF/D5F5aQMvTTAREBu9C5VYXG2GAw+L
         vktA==
X-Gm-Message-State: AB4q+uGzZbX6ysZ4V1Q4QIJj6L0Lz4T0z+5YnLKKbN0a6YfCa+umN9BS
	zoXxo1xtM5cIJEuZBJgImOvRcMHA53zRSTXo/0BsWIdwEPNfwZQhWdSCn4Vp7Vs5pbXT6JDwWU/
	7mY2btTLY+Z/ttWiqSQvT6Rp+g4P+9A4=
X-Gm-Gg: AZFdTZdWXRXAybAYdeaNfwuuVOPpLXhyweWs+HgEQWhUzIBvePHKAUTSYKQ8UFZPqiQ
	AMajs1m44KPpC1SWNHBzc8yt9mzuP5dNVDoMnw2rl3jndCCPmIVnO4qD7r+F2iJv5zs9A/7y9Ax
	fxzmuN0FbzcM/1DV5N4Oc5Yj0YGqzLRS7NyR2THgzDDhIS2UAp6OtS9MS+eXdx3BhZBaZiyWS2O
	r9wI8G/ksYctJxSC6Ldle7r7Qu+2KlBKiGWRtrsRxJbxlvZ2o/oLdk7NHKBXn7V+c5SfWFKDtRe
	4yYv7gM/xrgQ3twBmqXGK5TBS3KCXdv/4zUa1iekuRBNSIlXAzimO4febc00SZOSFyQWpx0QuJy
	mLUKa01v8/5G2pN8KW8R+gSRvnrEUV7l2eJvfpo81e2hYF0+cOqWVmXaf
X-Received: by 2002:a05:6402:11:b0:6ba:13ce:6165 with SMTP id
 4fb4d7f45d1cf-6bc9c6b58f8mr5478757a12.15.1796639687186; Mon, 07 Dec 2026
 02:34:47 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
In-Reply-To: <20261206-submit-acx00-ephy-tx-trim-v1-v2-1-d2c799a52f2b@gmail.com>
From: =?UTF-8?B?0JLRltC60YLQvtGA?= <vaksick@gmail.com>
Date: Mon, 7 Dec 2026 12:34:35 +0200
X-Gm-Features: Aa3M54o8YQEqY6S0yh8pQM6i8ihthT3rCYutkiua12PQYgkozhuUH0GV_uqMJAU
Message-ID: <CAFhCxo258TdNj_AfUWg2MivaHMw480FnkD7tHGCiUFGFWm+xaA@mail.gmail.com>
Subject: Re: [PATCH net v2] net: phy: xpowers: prevent TX trim wraparound on
 AC200 and AC300
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi James,

Tested v2 on two Orange Pi Zero 2W boards (H618 + AC300) on top of
net-next 76c4fde24 (7.4.0-rc5), link partner ASIX AX88179 at
100 Mbit/s, 3000 pings of 1400 bytes every 10 ms.

Mainline has no H616 PWM driver or EMAC1 DT yet, so for the test I
added, in a separate local commit, the vendor pwm-sunxi-enhance driver
(PWM5 in bypass mode providing the 24 MHz AC300 clock), a board DT with
EMAC1 (RMII), the AC300 package node and the SID cell. Your patch is
applied unchanged.

Board with SID 0x2c = 0x0505 (code 5):
  - your patch programs 0x06 = 0x5800 (+5); link up, 0 % loss,
    0 link flaps, 0 RX errors
  - writing the old value 0x8800 (-8) at runtime: 10 link flaps in
    20 s; back to 0x5800: 0 flaps in 20 s

Board with SID 0x2c = 0x0503 (code 3):
  - 0x06 = 0x3800 (+3); link up, 0 % loss, 0 flaps, 0 RX errors

No "TX trim" warning on either board.

Tested-by: Viktor Lazarev <vaksick@gmail.com>

Thanks,
Viktor Lazarev <vaksick@gmail.com>
