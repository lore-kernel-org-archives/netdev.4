Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127660;
	b=lgO523VPuajqbmcdGJkIQyy/obJLwqHlE2SS076A080rA4BVo8WBT6m1IYxEdk763lhn
	 7o0OX21jYjM/a0aE6nOHsSEmZ0ioFVKEz1URM+DOPgBTuCk0YOSoT6i3nS0DBkFvfaKXe
	 Yl3NOWy/Z1fsYYBimxI5SUFPLYIvRqz1RaCObUMf8y7aOxF1zRfj2wYs/R/aby/vJuC3u
	 JsEqtd0PvVfMcIDk8NnsWAuMbMQFjYdNveOPOv8I8s+IwZhnYx/Yc3AvRkR4WKkfu95My
	 JXwBA00r2agRw2Tc2YSzO+Rz2zzUC2xQ7uVzJLNs3V3W+bvda9uVsWJIPLqiieclTKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=KGZLXPH9egl+Yy4JXChcPgdWr2Jm9CYIHP9kcTJiuYM=;
	b=bPVuVqy3QmYFHOapqyz1BBtaXKLIQJN6fagzeYAGk4O/gaegr3wJRRs4qWZ/UeTyjQQ8
	 O7YXluhU8JXVr8UX6wmENIH1eJQmqWH+n/IaERAzIpbA7kj3fB6cGFo9Gy7hxS7rkixLw
	 QUHEbvlgy7GC4jq9o0DfFf4RW3KbPcbAbObYj6HUTMhJhjhfW8iZKSuDj7u1zDuyL3uJD
	 L4kKfP1Rf80YtOaihmqxlV2YbtWHq7nRGPNurJALFoEwMV+bj5h73w5oPUyZEdFu81Dvt
	 jOpFMAJaialJ+d/0VvRB8ACjKuvKBUHIDweTfHoaWjY50u3BIF+ym2kwDQWsvFAj/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGJsumZM;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32F606A31F
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 15:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA32F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGJsumZM
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so21638485e9.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 07:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798127658; x=1798732458; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KGZLXPH9egl+Yy4JXChcPgdWr2Jm9CYIHP9kcTJiuYM=;
        b=vGJsumZMWUEAP06qx0AWGV6PE6XBbjVOoNphnemQYG/jVykmkpGMRNea/0IDMB2mOr
         mHQa32/8F4MfeeKrEOzd9VQYapRy9UhGb2QQqXYTRNvrYnzZxaKV3pDfIFC+uvMltofj
         Pop9e4iu60nz/HMXqQuA3QwWI8XoRIfb2d0aHW2hGm9bygaYwbgVRD0NQXk33LM8TmNN
         WsHel4DUA7fbjlWtBZbH+h32fa0sIA9wxyYJMMaf8a+iYGJTnAucUnyIdvYIS7C6fWER
         rEPSG9E6FQpyFp0EvHKa9rsKzLelB+y0OMQo4nj5e0yiu0ao6uTI4M7zL2jIx/+AhIzs
         n0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127658; x=1798732458;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGZLXPH9egl+Yy4JXChcPgdWr2Jm9CYIHP9kcTJiuYM=;
        b=xIOZFVEFuGUCR65F9iedMFINzkU7yvgrAch8V00UwW6KrXsBLJzW4X7RuMN0mqsdNR
         H/zcsdjUFPE+aLk/58RZdPndfVCcbeOPoVAWgnxy7qqlatEfePY/fYEXO+uuxlol8ali
         IOY5fzX6tSqw/yAtkyHa77bCfFTbgjAIqQhGR7uWiFUfE+MLMjTQNQNbMbsnKVZ1X02v
         uaLbgE/El6jEvX0DqLMBI0KIq5pP+P58GwRpk503jxeKzc9TsvtaVGy8tIqZdkJgg0cq
         JWC0kFXTkmuWk8GjUH6YWbhO1k8fQcNtYZOEKRhihd05kynVg91lUjpfyZqja8UP6zaD
         eVlA==
X-Forwarded-Encrypted: i=1; AL+hErGi8b0lylAoi3wpofK1TdWbSVmvP2UV7xYtJqKHC5Y9/ZygSFV/GKtIIs9gaqKgAxJW+M5Z+iQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uERFJcqfNvUY0TU9SaljBpk5dijAun0SKels7qslDBshzy/RsTv
	RDl0H9dxP8N0lxyudmQxiTqfD5z4qfcwO8ze6M9Fys4GG1Z+9fCIY5ILVXge1w==
X-Gm-Gg: AZFdTZduVMHAd8ey/48anvQdpwYYzyS9hv0Y6bgqgz6BRvgSu8E1vGBQR5czuipt4bA
	jVKMxR9ODVVLZLHYGZMKiLDtHw1rYSeIIBLsAbPbWbHSURMB1GF1mHLE+AuQnVMg8rrxFa1OhjG
	73ZO5KBU+faDDHSqRM+N6fOxMuu7KVO7TFKPcCEg2daOjr1oB+Utrg0VbZVzHlT5UXmAc4mJAWT
	ocjaNhR4MD3uHd9BEcdadaZ69k/nnV26GreDDlzFdIPy11H1CYRXTF4cIbi6iCgf6D/V3FXig6H
	urOpF0mUhxgBX0NipJAURvQyzhlKqRN+lv4ggWPzhhREsNY+GIppFYSJfgQo7EdICWPTvboAPU+
	9Wp6bym3x4hoKDO+zMTwUkv70z43cyVIwQBY1TkIuYgY9bApOevhZO24z7IyHx3hl6NtxPFr2CQ
	e9eRJpxb6NYguPriq9IdMZ5Gsg0sPPB6GSqQz/4D7TThRWVp9brSnh7j8IEUip0Vi2qCXNPZwRK
	DO1zcwhRYUD/FG/8mGp4HALL23u/jjGGVaxwrecAg/gKCwQP+D45GcZEzALLAM3vIZH9VKrKXPJ
	xXXvpjl6JPbKOwncxGJ7d4xYALn2aNzVIZdRviKUeMowPiRoTuI1Fmth3A==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr153413925e9.26.1798127657856;
        Thu, 24 Dec 2026 07:54:17 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm449341665e9.5.2026.12.24.07.54.13
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 07:54:17 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions
 and slope tearing
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <20261222215348.740ffaed@pumpkin>
Date: Thu, 24 Dec 2026 23:54:00 +0800
Cc: Jakub Kicinski <kuba@kernel.org>,
 netdev@vger.kernel.org,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>,
 Elena Salomatkina <esalomatkina@ispras.ru>,
 Simon Horman <horms@kernel.org>,
 Jesus Sanchez-Palencia <jesus.sanchez-palencia@intel.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>,
 Jiri Pirko <jiri@resnulli.us>,
 linux-kernel@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>,
 Victor Nogueira <victor@mojatatu.com>,
 Vinicius Costa Gomes <vinicius.gomes@intel.com>
Content-Transfer-Encoding: 7bit
Message-Id: <6F3464E3-3804-4F75-BD12-E94A020B81AF@gmail.com>
References: <20261209121301.66308-1-163wangjack@gmail.com>
 <20261222125056.04d147c0@kernel.org> <20261222215348.740ffaed@pumpkin>
To: david.laight.linux@gmail.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)

On Tue, 22 Dec 2026 21:53:48 +0000, David Laight wrote:
> I do wonder whether there is just an excess of precision
> and there is no real requirement for 64bit values at all.

Fair point. Either way, it's not worth doing that for this 
edge case, I'll drop patch 2.

Thanks,
Jack
