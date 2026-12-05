Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489483;
	b=kODGfLKNnOBjlmVX6Ko4V1gcVMAgFEWwq71tHNGEHumbF7JRNF4jFNZuNkj6DDm88d+R
	 lXfDwPoqUqVSXSH33yMM6EDDWYosU1j6xqTaXzqRChREW1ZuGwh6ipAZXhfl3QJ6/WOW9
	 mvpmiSfxT74dpIyML3aO8GHYS9afpTWtj/RBPoW1km/lN7fceM6ZRQkP3v9B5jWxXaz43
	 h8adAVvPqzeFmwSwTkYGXEy3Rq+SQQAI5JOZFnipphaEKDjMYWBpEjfFzAJcjz1bA+T7e
	 Yht9w9QpVCJGeLh9xWX2PTJVzm7Gw+i12W1Ac+ZzEyKWnAx8+3OePn3MF3/RPUXlFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6PdF3pik4kA+3LWc26P9lVhcAiAJUaNh3GUEyYnsTYE=;
	b=jKZLXBYXLMntDY8T9p5exY5O8BviMKE9l5pd8zd7hVKlca3HX4ngqv3jLGRtcFzTOENc
	 a8dXt61pM2BOiFhPofX1BUaHgT6UK64zEgqtomgI6UelWOG8rhN27slm2Fjnls6RyG9oz
	 QuVwQeuNH79HgEjSArZj7bije4H0Lj/aPLAGxc5vDu9xPo3FA9xOmfgJebUccixRrU39N
	 YqzZ2UUi6GMF3nnbb/eJ32E1pzGDAesPr/3OoPGivNU+JGe2mGbJMnhcxq9Y2Cs4E6WmB
	 1nNX/6xsWAfaxnT20blK4PIRUqM4COFsV3F33/UcC+DLlNKppNlRXLBjxwyLvM+7Akg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rgRez6Fk;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD519606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 16:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD519606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rgRez6Fk
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c554563b826so27239666b.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 08:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796489481; x=1797094281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6PdF3pik4kA+3LWc26P9lVhcAiAJUaNh3GUEyYnsTYE=;
        b=rgRez6FkGB6ITRpWzc1RCwUIoxR2oVmC/V4L6HjyRTTiehNW1qaJjM7nv8Wl9xGUdt
         yCZxx43RSYicTf8UZp5oo5WKy29fhb4ghIM33aZpl6I78GIDP8y6TpzUJaPL6a/TVChG
         3tYdOyfDXZN8ZFHHHri7FOryQIUhmAaaYxZgCGc4SHyxuXh7X/LCU2Yitld6eiBzqvch
         ab7rESgXsG/myCzkFrTqt2Hjr1Ip1/JAoSLucHfoze50wU4THUP/yQ0D9HOFvvE6WEn0
         NaSdsTeNfkj7efEJSqrBwrmWgcJlGlFe1/au9i6DyCAc+kafGjL/aE36nudz5dI9rD0W
         IeCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489481; x=1797094281;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6PdF3pik4kA+3LWc26P9lVhcAiAJUaNh3GUEyYnsTYE=;
        b=ggPhyjClFtVvvHjgxNLN1VQdcLo11kNuHjK1IMWGxd9T4GMiPb/goDhEe2oYP7Qi0D
         PYpWwPeY4x9IaKfYKalVzL2Fz/9EJCgpPHbmOz0w99HMat+Ho2wPAg7Uc+1okEyRZvXI
         Hypa/JWOq6wqfTKZKc6aggHmIg4li3dy4hXaAxRYAVf6pHOYFPcaxUb5UoUnB43hLlAM
         F5hspTO4QOrL2RYC3PgFZOndzN3opg9HxxavEo6JoXaBxDWyj7lt3WsATVIj7VIFMFpj
         ZTQ+zq1j7lgrj+kNqPqWwoxTIz1POfnT4wyJZPOOCqalgfrQ4rAuQcWFgOtviueIPpfh
         7bVQ==
X-Forwarded-Encrypted: i=1; AL+hErEfS1y4vV5p5/DsQjnm4AgPIyzULN5ShJglQWt8oBRPuyDcPYm6xX0A8Q4K0J/9N9fo5iGfSvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+09+eW40xjUUzAY0eBEqP+I6q5wSKfgs6dEXDpsvaFrIhO+CW
	UVxVHdHXsgYnc1WLHFtJQ86Luasvj6y11gADZMcoB49EalZ3xAGkfRSlgi2rCkpsqQ==
X-Gm-Gg: AZFdTZcAX394PwUjZCXy6njfFkqOGn/vpguCVJTblDBbw2pSSie4Zvq5IPLxlNmPbTM
	iL8jhsKos+yXcESrwgD0+BzDESDzOnUJpmI0ovA9qd7f+xTD9GzKSY4wDkjfOHjciq6dXi/Hl/J
	alw4K6O8KGV+rSBNs2O7jU3dBa+rtitMxYuuMSS0t+j6H9E3NyQB1StFOqpmOi6UHweTuEP/E6S
	9x1rgNMlUXDdT5a1cVEDFQUFtlDg2elVdKBvDRYp0WHbRLJFyR12KptozxrstiOHt0y20qEYW/z
	jQ01i2eHIONcWC0JAbzERr2UWWwx+7+E+68juq3J1Io0037kiS9zGKHsm2/xqv0bKoyTt/wzHEL
	8Em/apVOhSXQlIjzwH+WTzfZxUyEHfw2cCbQPBKxyIjBEWVQ2ixv2rmxJoSDlLxWdFY9kiDCxbb
	+MSbMYARwN+7AlqLHGkGT/y/3cDMzbu3zuHPjti42ZA57rDGjjJwaXF7HM53ve81OSP6BZBQZNn
	ydKGNnaKoGlRJSL5fA0zrN3h8J+oC7vn+Lg/9VWgU61iMWXChcIa3GR08vNbC4lc08i/fy9CWg+
	LCijHzFFZCp6tCwuhxTHYPxaJiWmMwMZqtniSYQez0aW+sBM884gad2v8QT/sKc0oUpfsUeIHsg
	6iXqOk8zcuc9+FA62XUdgJMIjzo7P885h78spkgZ3v+q3oUiLgoH5HyCcpXT9TySn0CRE3iq6lj
	FEQW2SQJOxxbuFW5iijdg1N7PqAe31Zhf0V7qmxjZbQnLhKhEA6JUvmXa+/J9DdkZ7I0C+O7pKu
	/AssqpI6ZLo8fiLYP/NYz0ZWuf8CfHhlLlarF7ejZORRsRmUSc3ntCxjx+YlbHmVZlr7cJwPmjx
	prGww85ih4sS
X-Received: by 2002:a17:907:a892:b0:c51:5589:31dd with SMTP id a640c23a62f3a-c52490b5f57mr666898466b.22.1796489481117;
        Sat, 05 Dec 2026 08:51:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.106])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm259457066b.15.2026.12.05.08.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:51:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: toke@toke.dk,
	netdev@vger.kernel.org,
	jhs@mojatatu.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	victor@mojatatu.com
Subject: Re: [PATCH net-next 1/4] net/sched: sch_cake: give the shaper timer slack
Date: Sat,  5 Dec 2026 17:51:20 +0100
Message-ID: <20261205165120.3563776-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605360257.3146.12392342891161576726@kernel.org>
References: <20261129151144.2194312-2-julius@bairaktaris.de> <179605360257.3146.12392342891161576726@kernel.org>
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

On Mon, 30 Nov 2026 15:46:42 +0000, netdev-bot+sashiko@kernel.org wrote:
> Below about 121 Mbit/s, is this slack shorter than one packet time?

Yes. v2 sets no slack where one packet time is longer than the 100 us
cap, so the timer is exact there again.

> If a user sees added latency or jitter from this, is there a way to turn
> it off or to see the value in use?

No knob. The slack follows from the shaper rate and the device MTU:
four packet times, capped at 100 us, and none below about 121 Mbit/s,
where it could only add delay. The comparison with
sch_fq is gone from the message and the comment.

> The same slack also applies when cake_enqueue() arms the watchdog while
> the shaper is still paying off earlier traffic.

Yes, that timer waits for the same next send time as the one armed at
dequeue, so the same bound holds.

> Could the commit message include some measurements?

v2 has the router numbers in the message and a 50 Mbit/s run below the
"---".

v2: https://lore.kernel.org/all/20261205151156.2702805-1-julius@bairaktaris.de/

pw-bot: cr

Julius
