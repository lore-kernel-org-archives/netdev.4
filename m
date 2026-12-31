Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753236;
	b=n8Hh6bjz7/v8haBEOSrJYysFAZfDXwyxLYsahHLvXzWeiXOnw5y1dCYD0sC9UNDA1Usn
	 P/fL8ZXVzQYE2kaE5dAKkq3sLZaciLIFFZlTPUz/Law0XVqoTKBKJ4rVMrYdbJj+zmwAm
	 fo1zTmyfcqSNWy9rumDWqve+4SSLLl2w4ObIhgm1c9R95hXmBHQv+QgpkcFVKlgHsUcib
	 FU2OgM8uJfG29bhRAin629lQNQ+dLDawJ73rJhYAu4lXZ9oYPdki7oKoGHqPncjSzCHjf
	 v/8vWtzOEjlaw518N2jkt9bPB5vayEVSO318+sk8pkqKpHg99Sm6DrEl7GaTmc6nlrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
	b=gbU0Q6Q+lJ7yKDO6JeFfHjrPYVn/WkfKFCSfizKsoQ0Y+eIcaxxk5L3IjmvlqTUFNl4o
	 gRqnMYi5UoveYLoIkTzab/aSODj3rGVAFjBodITcbikInFeD2TIvZrU1yZvacdMDuSDc5
	 F2QB+JvgrvFrDQmG2OJKWzEHPyseyHobmPpyvldnDz3KrSAR4BCteymour3z7QglicckO
	 LTZPgm8chBPW3tAYN6MBW8dj1tlLnUlbQfhr5spzJ2ddHC7V3PtpGa9Q3OiXicT7g1N0g
	 ysFdHkUyzWk+qNemoL75eRjKTAlGeobqhbF0BVtKABO2xh8XxbD2GCHiY8OHmPQKTRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqoCNgxy;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834EE606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834EE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NqoCNgxy
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1d6231bbce7so5571627c88.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 13:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753235; x=1799358035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
        b=NqoCNgxyA8UGYo+D2dz/QPyJuJpGbeUj3DiufHMnNDg86BuHP4njTy8zYaIb29b+W0
         pi1O8vFtbkDJsN2Sy5Hf34IEkp2itbYmFmasQeNcjjwe2u3qXSmWzNcVb23H1KNeywNX
         UrNkI6C5fS3eUtLUCai0g3PiMbBEaRfEI2FykksfB+3pLtsiUIYocLbJDGo7F6QlPXvS
         L+tLy2DvAi/DDDG4oHgvp7gDEqc2DA8hv4WZ5ISgL/FrILlNp5X1ZUp4onnK/19i0xQC
         /NGan3ey6hL9+TieuFhJfOgDie4it8jquwyVJ5IYyjgIjtfOYuYx6B3EZImfqu18m7O6
         5cvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753235; x=1799358035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V2wZYFyWdZYQHUsXWzWAsYFRvi3NVqNlqrWdtWmy3dM=;
        b=SNnaEzQQVIYJYZBN4bjhxeJ22iLjF8Mmj6hLiVOL7s1BE6kdRLIZSUwlY8mZ7WgHC6
         KUYsF0GRZwZNZE0A1UtZjVtvZd0RkauLSQ5MCGBpJay8tPS07FiStxxtTV5ND4T/21dW
         DeAZ8NlBFcFOafCy7doMvu2zXL8oV+pot95ayr2JOOe9UUmZUXZS58KLNlsnIE+Tz1aZ
         ybd/7q2P1eOQvym6Ha+6QHq+82x7nu9z4NX5Z4I4uqGu/PkHPoTJuX6E/1QMCUF0rmvd
         cC9dQp+Ou1cgj6xEww+0ocduoOouxMXwutjfGuZ2ZFWydQkzhG2JjRYQmupf31Kbitgx
         AXbw==
X-Forwarded-Encrypted: i=1; AL+hErFwZPhUUlEiBIoSFPodrZGcmD0LeeMrc1I4pRYgXc5AFHLWKtzmZs9dAoIB2H8H2Gf5zwq3sGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJBws6seMgItEiZ3QF1QHSmQl6lBfj/2bIVSgjEdyLGkw0f5ut
	mz0rayXVx0/y64kK8LCaZkpSZo1UEjLlhpp+b08kqj6v3YHUxn6yKim+
X-Gm-Gg: AZFdTZeRQPAe18ZoQsuX5bP+u54aBQ4Ja3Z29B4R4ajFahto1Nm+jAor/KhPsyf1meR
	D3udskB8Zf8uhM75flrPJeTRDVhTywi7yK/KJt2PZK7lcE7xB4Qh1qRUqPWQxwoSanP1b7bMmlG
	xWKToNFnJw05UsU4h+g0sWYqnm0EeLvVg7h/WcWf+j7eSStCqxCz4gatPGeM0Z8pCill9JG00+U
	EFNMhPrly5QMCHkBoILBqo/L0GTBe1FCGTfdReUrA0EagkOQYUF5OLWo5wIIAk+cBeJkSWn10Xm
	5DYuaHyLcfywWf9ZuJ3Utum2RbYWzpLVxWnbq2GQDu+bmly/ESMdM04AXy3rhPYC4uXUplL2C17
	v2omHuQALo7vI2UEiopeuWDZipvwspO+5KzdjzzhFvyA+FSbuL4U/++Gwuy4iNITxW1cJS6ktJ9
	N+pewff8cg3rHM73v0YsAzJS8olsEOWcjSNQ5kojHdC8sMGAlhQTLHvo7Laj8zo/AR1HN5yg8BN
	u76JSp2BxLfxlNcM3ir6wyBecxcBVOeuB4+zAQN3DmluOK4z72ZSOa3sD++0bISc+8YAnz/wsDf
	G+F9+2GOp//pnpnzcyljn7OBXT1hh/QQ/do=
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr49995461eec.17.1798753235455;
        Thu, 31 Dec 2026 13:40:35 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm140283090eec.24.2026.12.31.13.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:40:35 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 05:40:27 +0800
Message-ID: <20261231214027.3330766-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231203145.3228893-1-0xbeac@gmail.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com>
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

Please disregard and drop this patch. Re-checking commit 5efd97e6f0c7
("vhost: synchronize with RCU readers when freeing workers"),
vhost_scsi_release() already stops its virtqueues in vhost_dev_stop()
before calling vhost_dev_cleanup(&vs->dev, false), so sync=false is
intentional and this race is not reachable.

Sorry for the noise.

Regards,
Yuansheng
