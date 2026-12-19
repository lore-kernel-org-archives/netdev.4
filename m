Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663708;
	b=RUu4Rpww298+fhhcOCNA/WF56/J+Rdphw/rgHBsexG4qRNqY6hHZ6DKt2WRMzUYDBUy8
	 Ykz5cOwHQnpHGzvTs8RSd5ysaeddDg4bdFDRnSKSRbVjjcU8YCnfcaawGCDJ04Om9j3KL
	 9YxPphccSgPvZ5rd8ij+CZty3A7LPCPWy1sIfLETBBBuZprdl4pzh5/+OCJr1IL9tK3eG
	 x5IdMUeJAvU3HjxenGmCQlXANK/YZqCzCGHDBnCsmUhHobnthl5r7ujsIn4arvCLFVBgH
	 PkvkZW+sQDC29P9mnibf14CbNxhGqzK+G8ik8JivFjbBj86FohK9Svi1JnHFqwn1ZHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
	b=wcq9qQeIdOQZKoYP5FPyDneQ7jHvCE78h4Ki/Ds/hYQNPxBXqN9RT8pXjrP/76yLypV8
	 fq0vadbkBNQpNO5n3dHOgoDl5CTEDsWXtDvXBBa3wqw7eJzvSNGYnHkASNF4nz7f3QZ9t
	 /KV64qsq+YRlOuHm/w8mGABMYJtLfHAEieY4xPOsVW1Piu4buXhM88DPfyrGbviT7x15D
	 4xDyOmYWs3pqS5c5xRVlYD3COC0ycK4aHgwB44RI7oi2AOK/GkgaYV51BfyFyvShwHh1d
	 RTcC4OoGsy6VrDWf04xEn5o5mwPumOBDWhdJIDKTLdYuyFYIgRGKTNRFU6EXqjvbMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=n7KiWdht;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110E0606A688
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 07:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110E0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=n7KiWdht
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1100557a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 23:01:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797663707; x=1798268507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
        b=n7KiWdht1QeLnJNW2KEfHd3fffJ0H9egkwxzlfB9dFBvY5sty0Jlkajn7Hf7nM92Cq
         OdZUY+e6twqEVjRVMEcS3foZw6O8iRX6fj3rrvi8kP20ADY5FvvOUDjld3a8ALzw1q/A
         iKabHEloLhj6V9Pwfx3AiBzldXHVlWzo1l6PTd9FqUZATbsfcWNZx/AxooRFzFaEBLpD
         BCB4E/gu41lMa2iI2We+vKGlpbTjnnvUIqWjY5I837AlqVJ/M+2nkHA5+yG7dWehd0WW
         agH7waoyh3W6a5YVy00yb5CpNwjbet+c7LSBBiFt/V7hDc1J5nYnLPhgTeA2GutTtJKo
         ds3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663707; x=1798268507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AO1Q/0Y+Eu9jc6lV/K6FIHM+I7z28dpgsT56olMZmhM=;
        b=n5H2ljSu0ihAUZH7qUiK2blSthqB98mViv6Zbqx7QB0NWw8qbCz9OQax7ZYooK9IKJ
         jhfO7QL7Pr5OZIlZfrBtxyAG1BKvo/nGn6cphByWdpwK8CSjlagMxwkSHWo+HeMFT/Bp
         f5nItsthva3qDbsF7C58IWlalJjHICvztvxkXCke8CFSF8ooV/Ba2c/vUMd10T+GCf1A
         gK7CDLGCMrwUlb4iOQd/F0iM8euqsgE4cK5ZuU9eZRLeJQdsrJl8v1Qi/Bi7v89Izy2Q
         zgIYVbSOyEWv+TqhEVy6/nIumyFStQwc47vHaQNbzW+j6ywUXJe3sxLdVh1aaUH+sfbk
         gGHw==
X-Forwarded-Encrypted: i=1; AL+hErEqnrKKSXJpvNfLsrJ7P8fCAOZGWsBJPq8wfkx/mLzLIZij44M2N/5C6i0d1yYC0XSMvM4jKoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcNtFJ3lBamaJ5q+SQ/MeQXSNj7TKsTB35Mg3BVFSqeeKWhRnb
	8I8IZhHAn1OoY/t1Yqz28lYAUTHdn4fAzzS1556BwRLCafT2doPM9yEoMdRK7/vyL00=
X-Gm-Gg: AZFdTZfMu5T8DUTZtG0L2k0wMy5ughOMwJrCvOboSMyRAodHnEC6038ADvOdVNmVBa+
	7jwxWxDdpZcwyn7rNeiG8lhAQWC7LNDexgIoYca0HfLm0+h7a1UEgVTZTV/KKNnNMBUx06CzpRl
	56OQ6miUbdtSVANtRYH3dbyKlB3vT3ySqE+oxOAx9nqZS3R479WAVHJ0bGzu/HWndkwkrrk0k+5
	5eR9s4m5Tkq16UMwFaBwekzLnKrvhUqlsmithVzpqmQcXCE1+RsTpcE1INBUYRyCxs7O4vjbDCt
	BID27ATfXlQTN2J09dRA42Z3TCbIWbDb6Do73eka37GO8YLcXk3qKUKwhZ9oiVO3DSQ+ocYdUw1
	3hKTVYH3j3V750ihux3CuwHYDcVJrV4HvdqJgTacIqO/wEsp8rRWG5ZKv4c2ZGGOW46VTgEjpNn
	W1V8QxZ1+X/Q6myhAtOFpgk6bbTw8G8C+C/p/5J7yYK8mYdyVXV3RUR5wGO6HFFZVz9I62QB+9x
	h0nW+kqgIojvGYiIV9KHbNRHeMGSs46fDJckbvH6pyp+PzD+Nq1ypdn/kgN3aYU1s+OW88vTl2i
	Dm2KjDZSn97fBMhEbWvmIk5cRkW5nuDsrNuV+Gnxw+V9eNmHspLe+u3KFx2B1hymrF1+J7Pzi8R
	O8scqi3LO+gN/UmEkkuRkzQCmnke/B8yU6pku
X-Received: by 2002:a05:6a20:7346:b0:3fb:2086:9060 with SMTP id adf61e73a8af0-42cb5eaa931mr1086970637.12.1797663707389;
        Fri, 18 Dec 2026 23:01:47 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm767512a12.11.2026.12.18.23.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:01:47 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 12/13] net: ftgmac100: Guard optional SCU reset and handle reset failure safely
Date: Sat, 19 Dec 2026 07:01:46 +0000
Message-ID: <20261219070146.2228524-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
References: <20261218085656.3904602-1-william@wkennington.com> <20261218085656.3904602-13-william@wkennington.com> <c20629ea-e5f5-4b8e-add9-ada37a024065@lunn.ch>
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

On Fri, Dec 18, 2026 at 02:24:56PM +0100, Andrew Lunn wrote:
> > +	err = read_poll_timeout(reset_control_status, status, status <= 0,
> > +				10, 1000, false, priv->rst);
>
> This seems like a reset controller bug.
>
> /**
>  * reset_control_deassert - deasserts the reset line
>  * @rstc: reset controller
>  *
>  * After calling this function, the reset is guaranteed to be deasserted.
>
> It is pointless to poll if it is guaranteed to be deasserted.

Agreed. I dropped the read_poll_timeout(reset_control_status, ...) loop
from ftgmac100_pulse_scu_reset() in v2 and fixed the actual reset and
clock controller drivers instead so reset_control_deassert() and
clk_prepare_enable() honor that contract:
- Updated the companion clk-aspeed patch (v2) to perform a dummy read
  after every reset deassert and clock ungate in clk-aspeed.c,
  clk-ast2600.c (both reset_idx >= 0 and reset_idx < 0), and
  clk-ast2700.c.
- Added a companion patch for drivers/reset/reset-aspeed.c to perform
  a dummy readl(reg_offset) in aspeed_reset_deassert() for AST2700.

Thanks,
William
