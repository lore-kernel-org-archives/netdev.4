Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064695;
	b=d8NRjJnj6q79s0LlKtJfGlysmuhPHbHSfNySKOWVKdkxXbldxKSwNf2Eo+y0Yrczhq+g
	 LY+90XDboxFCgZM3Ppwv3tWQYAzWMGbPiITNo18a4FPlTtfmVOisAQj02C8Cq3UOrPMCh
	 uQ/KQPW1mcUudmXJQXJ7NEGm5hHjsiWMHyHrDDt7LGRJfTHDWnbb+gAwmuex0OU72m3PU
	 nwFIH6KgfS/qQu5u99DGwtEHpLQNLnNraStBqzLQne2jbHD+UNXDLCaFTT6Dui71iqdlT
	 RqcAamyg6mzHnSA4Z8z2GMoFqXnEbK5ujgcKhOrvSecT3NRLXbQGPj71kMY3rntDQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064695;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=G5mp5eZRtYirk8WcIhUhorkUgvXCvp3kI3b930217Yo=;
	b=R7DGaM6jQWo8rpD5QxqH3Gy7I17uDOFdVCH+HjnhIX7u2SEr//4+o8jEM9GwFToSxrue
	 jw7VMsgYorIhfk7vy8OiBAoFq76lyYJGxH1K5ZfH5SE1W5AWJDP/958fL/luJNqh1b5B7
	 rYTQGgdK2Wyig9h+KnnquVf8RuAZCI2UQV37LDJ81syULeNFWsP/5rWXkeyW6RZpdou3l
	 8JZf8Oa5O/rLMERad7K0mf9kDps7qAW5gg98elsG/YgeW+CHsKnwgdxLQH+O4vDnyF+E1
	 1/iCAwtFajZY/fQf4bUETpz7rlmMD+fc9DXM15Byq3go9q0opvBuFu7RyIijJEbVxTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE7D606A31F
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-8667f7cff71so800076a34.1
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 14:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064694; x=1798669494;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5mp5eZRtYirk8WcIhUhorkUgvXCvp3kI3b930217Yo=;
        b=VmrTzm/xRgaJM74hJGoU5rIR8YpSxQwIy4A0Ksjcx7rgHzrC7ON1Iz21kPBTD0ZFLs
         jG7Bve7vdNiTV5KPDQDHgkyiYgCFAF2J5Q3MLwpNSzaTNo9jQwLY9Y9gsGqMpJf/H8lo
         gmx0oc7Z+o1I+OzeTpYmcIZi2vIYyEVlRPXvJ/kPD+OU/6QNm71lTgdJ+TG1yDO/s8v5
         Bq0USfqpqeYzUnsrwm+wFYlINw9n+B8HzcveXGdqm/IdkEt0B00lT7e2m5QiGqESne8t
         0C6uOD8oU78nU1Tb0xKmlpxdY7g8mvFiRv6SpaGYmscoBVVCN9idfvIMZHDMpxQR8cW8
         XCeA==
X-Forwarded-Encrypted: i=1; AL+hErHFQeGSWUYQLkNgpNjPsKBnGtUMs8d+9xSZd9hjqUcF8byOwXljuSCoatCmYGIOcJgrIPH8kmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1RumRitlmJel1zmiZusD9VV03iDAETuDsVCKw3jI2IYuYo9bt
	oqsNUx+i31zrI7KdSTr3PR/MvP+guz9FQRr6pgkE9F85uFRfr6y49PR5pP2CUlZA7gU=
X-Gm-Gg: AZFdTZf5IS833SSI4CSjJULnNMcmv6vhZqCkUz34/djOcjM8xM0V3kJcEcGvmRpcXlI
	eAWdcvxZLv027Fv+MWW3F3OX8U9PWtbC5o4Az49u41aGVhXhfqLOrPp9f6js3Pr8HFj28ZnCy3S
	om/G3fomTjcjX9RndYgc1VIiphwDVByGXTGCs30374aVmCa11UXEIZQyABWdZYpUUjat2a5Rm/G
	MHaOyissfvkXf25o4HjIGZ/gHM79J/f3aXnIZMi1dm3rdd1egvq4yVpc0fqiG43rkLZSyAUY8Tq
	9xvk43kWzUZAYkTOiWbzDWPN9hHcgqPqsgC4/WXJYp8s/0V6NDXTG947saSKcWDaJ1FpqbLfCp7
	r+b+gXeqKYil+U0Vt2Wpm2Y+EjldUEH+YsxOQv+K0lDivd+ronDFFRJcYKvcEIqzTn5kXT0k5eU
	p1hF66/uXwI4tRPel7u3lLRn8kWCP+qRsgXaGNGLsJ8BGbg2kgFMaukj3iwP7THxymN0ebhIieB
	T4cs5jlKnoIY+AvKUKlHsRAAxfSCX2istvgjfRHzbQxghy4wqrKxNQdzrLWMgKgsZsXM86CBJ/C
	tmeJhPJiCuCBFRwecVPA09VlWAbJE99X35pCWFJDDc49llk=
X-Received: by 2002:a05:6830:410a:b0:866:6ec4:db8f with SMTP id 46e09a7af769-86684002f29mr5775125a34.12.1798064694537;
        Wed, 23 Dec 2026 14:24:54 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:7c69:4983:8f75:9322])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b79ebdbsm12999621a34.9.2026.12.23.14.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:24:54 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	hayeswang <hayeswang@realtek.com>,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] r8152: Initialize the read buffer in generic_ocp_read()
Date: Wed, 23 Dec 2026 16:24:48 -0600
Message-ID: <20261223222448.2860298-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
References: <30ba10f4-a732-44e2-adc1-7e4ab97a3c15@linux.dev>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 09:21:28PM +0000, Vadim Fedorenko wrote:
> This change covers the case when the amount of transferred data is less
> than size of allocated buffer. Maybe better copy the real transferred
> amount of data (ret value of r8152_control_msg())?

That works too. get_registers() is only called from generic_ocp_read(),
which with this patch zeroes the caller's buffer first, so copying only
ret bytes leaves zeros in the tail, the same result as kzalloc().

I used kzalloc() so that get_registers() does not depend on its caller
for that. I can switch to memcpy(data, tmp, ret) in v3 if you prefer.

Thanks,
Weidong
