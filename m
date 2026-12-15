Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292831;
	b=sqhhqrRkReN1fntHhgIdC3NQceQ5qWT1AeBmeF1HjhnMeGPY+BuYJ1ufcsg0dS+7akay
	 p84ACjUBIpb8Dh4+44xBRpqSRkD+uxun6id5m9l2q+uIgIyIDq2umo13N6mJUqkvTMELz
	 W1YyGmkOMtqnaj1mAj5WaW63SvJM0bMrfigUf0027PAPu22FwDKfD/NlfZS+vOS92UORp
	 pzLrRYUljcvpoChkOpZ5eGx0+JPOyhQyd+2c7zuAoRthHvcFpevAlPY0tohYO58FVw9IH
	 G4hMC69aqImtAkFbVr3+qkJ2kR44RxYXF5k/Im7yjzxGf/hdAOEofjE21ISEJqrDTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=FmMaC9/9KilfIHZmvce1YAgnUpxyGMNSDv53tL9TNbE=;
	b=kfVqdcjE++EE81xrqPNXA+3bIRRyu2Ls8dYB1L914j87HRvi5pyUEZUzgpUhRzaYg+Qk
	 RTa3igXw55YhTOXxdQlbiN2jejuyFlpLkwHM46Pq3ho1j9q27z3g/o2kP5kaXTE5jxfNl
	 hq6xXEPZrHG+Le+KGTTSJ06iOuE3/ll33UZqcqbJpJBou8moPOMbTzR4jZvtFgtQmSrAQ
	 18Z9o/Jjmq49actCzvITJRy/INAqkDPMUBK+Vyl0DYc1n+DztO1D3gTx7jhpbofNQUhHi
	 Qetulv3M9uC83UjY1g1FjmQIrYuzS/oE/qoabKqfu43/XL3D1iWupMP1OhVIUp6Et/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Yk3xRoo2;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F3D606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Yk3xRoo2
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so177765c88.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292830; x=1797897630; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FmMaC9/9KilfIHZmvce1YAgnUpxyGMNSDv53tL9TNbE=;
        b=Yk3xRoo2/K0quPuPsUP8lQObahBIXxa1uIoYyEB9C2y5Lu9SOjIAW5R8W5DEq9k5Is
         kfaXVB4xZ/n1o2HVhqSq7SZysJQebJltgYkMrk2jDRnELA/GJOtHR9Sh8HjfSlbVkecO
         z0CjBFqobXMZEPlrwf2aZEk4VK3d1USxHPgXjTeS/OgVLQYOM9sEjGmVFcM9cc2UtT3O
         OKLsfYMcif5dvGHgcV3Ow/iDztgtzbV/3hoE7kokdA4fPBJFk/NPphbvx/zrbMB4I0r2
         x5fKs0OIYM1xSM8D9N6Fze7LydCXt1qu8Vx8MqVFHMJK+wsnAJAtLAVdbZb2D1IcbsCa
         BXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292830; x=1797897630;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FmMaC9/9KilfIHZmvce1YAgnUpxyGMNSDv53tL9TNbE=;
        b=2tgGscKyzIG21dKcqrRyCIsfzA5OlaCsuhmEPotJYQD99yZq55Ru/efOFPzLGpSexL
         WZRjmoU7ItoK9yhvFvqu9VE96jQd2NGvMUrVOxnfwp1hVPqO2giWGV0BbCsSoDUt3wJq
         3K+y0CQ+96VR3cdtGozaksf0IKJ1DHh9IehoS1VOJfUrWWMI5x1sgcVMB4O25kUvC7GA
         l7lzSq5FBY4fzCMlaioZiozpMfBdwurjKBHpF7wJxZQgIMv0Vvb1sxNcxE79HmJjS0LF
         2OLBf3oNSyD+5JcvBZqh7o8g6ra8O4P0768UW/NfPxJd2Zh8m1ZlMtJcf1kw6tH/CEZ8
         Z8vQ==
X-Forwarded-Encrypted: i=1; AL+hErHqgZKzPOXV1q5ZtqgjCbSnGZPXuvRVM++h5A4iE8UMQo2iGpyOOH7LpQhrATCTzzokZQveK/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgR34R9ItZ1i3P8ecibyDefYftW0Bd2HX4f+J938FOM1XUHTCW
	ejdQqvuWTq1f/RpmG+nJjHdCc/e+3J302rvP3kZ3X9jtUckVnGuOvxdNhaEhCxT1PGu3rGCN/5y
	o3KiGaU0=
X-Gm-Gg: AZFdTZe/ZH/f5SJP3QN3TmKxsGO7X2IAHvl28sW7WurNk6qmycKfMWLkC2OgmA1lDR6
	EAI+9aVAhIXy4e5W1OsJIHwVf0xFUHIaSR34fKfBARR9Uls+gGQi07lM4CuBccg4AdUwqgQ10BI
	8HviQDPiVvcFDE5gs1qjMoRo4wofAS4NCPgKQeu4wfdCu0ZdMKFLKMwFURcZKwD8aYUVbNYtRGP
	jf92aqEK2wzDI1Bt7pw6EIahfshawfSfImPWErneYK7VmdCWNDbYc3FTafC+HP/f5XQMhmtsswI
	lprAib6kd8aO3Qk8SZxolbp/k9EyFGez3I7rkUudehbz6nbhxAVQb8u0zlyQy66a6TxVcVtF3Aj
	mG8l1XPEqW/aG5uvKOb0J4ar9L2Go459y899CZ0CVXGaqe42syihFyFSVul9LfB8AJ+WCEZLkuB
	Bj1NHw2MMFfPiuPqF3hGCZ2ej1r8yL35VjAD+v0UhiTfaQCKJ+xed2dzGW/r1QV7t0SmbiWVGCV
	x6A4wpwG6SHlHOq7DI2YzCe6dP2Rem3hbba1XrzkiGl3vbifXsMoy2/IDpwsSWvC6BtBRqOwKhD
	jRF5zB8C8Ldwdfendx6+EZHrzoSQjFZklKbGFEfchYxQZLPSfxJivDZ+/bNN7rYygoovGB9nSE7
	iBDbmflS5xUv6ADT4AMjAl6uslhPrnHLvJtHtxObI4Af56Kys
X-Received: by 2002:a05:7300:640f:b0:386:c666:ec45 with SMTP id 5a478bee46e88-38a40aa10b8mr361726eec.12.1797292829619;
        Mon, 14 Dec 2026 16:00:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm273075c88.4.2026.12.14.16.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
Date: Mon, 14 Dec 2026 17:00:27 -0700
Message-Id: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBBEf4Xs2TVtIRY8+R+GA5RFKqbgtiKG8
 O8WvHqczLx5C3hiSx7OyQJMk/V2cDGoQwKmq9yN0DYxgxLqJJXQ6IZ3ZQM+OTDqvM6F0SIriCA
 SI1Nr5/3tCo4COpoDlL/Gv+o7mbCdbdvO+jDwZxdPcif+OiaJEjPdFlFj0rRSl57Y0ePY9FCu6
 /oFYo3QLsIAAAA=
X-Change-ID: 20261207-nowait-qrtr-78b80c7049ee
To: Manivannan Sadhasivam <mani@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

This makes the qrtr tun file usable for nonblocking IO that is asked
for per call, which is what io_uring and RWF_NOWAIT do, rather than
only with O_NONBLOCK set on the file.

Patch 1 is a fix for an existing problem, poll never reports the file
as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
for a read, and sets FMODE_NOWAIT.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- Add patch 1, report the file as writable in poll
- Note in the commit message that FMODE_NOWAIT covers writes as well,
  and why nothing is needed there (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk

---
Jens Axboe (2):
      net: qrtr: tun: report the file as writable in poll
      net: qrtr: tun: honor IOCB_NOWAIT

 net/qrtr/tun.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-qrtr-78b80c7049ee

Best regards,
--  
Jens Axboe

