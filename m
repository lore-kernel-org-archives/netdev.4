Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929349;
	b=N+W7/2uIgA5edhyQ9k0jTNmJP3EQUp05sl5t7MThBYdjZfgGBPL+Iu6ZBPozobnnlE2r
	 WSVCZBm8M9EPcKZ2Ay2qPwcMQjaABrTEJa+ITDI75r4JVBlbdK890pJojChTKwl/tIuM3
	 a+HtfuwKAmSdrh+3ck+FurvzhBhNi4RvaZQxamvtC6XYIntWEB8ee3dC8MrmrX8mkPQDf
	 hNIv8o5PEbv8WE2UP/DOj9fbHYbUDMrpyrKxLZ2uBswOvYanBvhNur8LKzvFJYWwl9+Z5
	 jnNrLfOxshdtkM2RodFUsCCuiMu1qBj0DBolWkNpwrOTswCksanKh1Kv7q9CQuLvqWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
	b=j6hOUmsm4AcYAM5s3S9adn6fcabniQgwDd9K+JKR3TyM97p6iSEJzvjXrFU6cHWgHVg1
	 rTMNz1ISB069zIJlKLemp2shRGPtbMJ2GBzk6UrL0x/MXc5OKs6jnNNvjtpW2o4P1Kl7u
	 ZlrxUYe7qgosNYmzK8ie+ae1/oF7lhyZHucSbWeHYlPFNXZh4beU4Es0YhXKevcUFFXUA
	 Qtx1iEJ+oKlef+0Th/w9WQ7pV++lhqnTlYuHET5x7HKYUdwKFFaOJotFcdxFCiU2pvu72
	 FCC06tQyYZnDufhi3LoVhz01YstYvGLCB0VhTi3iMUv1MvobOkhy8/MYMC/JVe7/vDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APH5lv3O;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D181D606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 08:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D181D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APH5lv3O
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f776e574d7so1976925ad.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797929348; x=1798534148; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
        b=APH5lv3OOraSYN7pc0gKf3ycvndpUy3pD8bqg+GMNz2h7vn78Q9CKIZzhwIDfKjmge
         bgjEDlTHPUlBa0gj/vDJGnDZgI9zROXOUVfHuEZ1W03HK/nH0OmYnGA/Uuk8nXxO0Nvb
         27lZmFszur/CogjZpN6ezA5zYp3ZsUX5GETc8rgRJ3YkhGFhq4g5b6M2XCWpeOZycYSy
         xh93tSHRL2ITk1WZPAI0SC9q6LgXjn1PpiojaYMDFbHJD2EcUttbD9uF0hyk5ESUpQJI
         NxlO2aEIagIiBDJFJbrJgI5NlCbo9W5AjTLfxOjDbTW4jO24I++ornnExCKvdvC18tH/
         s08g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929348; x=1798534148;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KpUCnwfTIh4trpUbvRbparGHHQvkbfqUHZeTHsySCek=;
        b=Ih3eDtyYAiQM0Y4+470QS6IDhK2TYXGNoVtVZMXpnwG3MwHXoQyP8pd6iJic7la8dJ
         xtykAHsJuFUvfiB6OPYAhwiRv2ydzWsLUdjBfp0zYkeDFOic/3Fi4AQZF9Xfps+RDyha
         VZqaKCikP95mep0d++89cEmvjttGx/k/c4ctKgiEbnfgXhqccKz4cYN3VoYv70CgspaF
         mf+ZXhIpKMF+xYqHmrT+IlwQprWbrMvyUQpRv0eG/RChyW/yhCmayuH39gBAjmws0/R5
         Vq6flV6qpilwsJ3/7Dkxk/VwaUNwDyTHSyLjD7AUmmNC6whmEar2i2qSgvXFeNW54FEq
         KdJQ==
X-Forwarded-Encrypted: i=1; AL+hErHEH7rAngn/aknBDW0AI24hcIPi88USUX4q1wDJce+7qg4ezvOL69dCwGD5rEXGn1FXBO7Tomg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKmHW86a4GbaHrggXGQcD/0Ds+8FIn2IXIJMSodRCPGVeAuPqH
	dBxJzCsadLKCk7uOd/UdExpwUTxwM4QOm83ItRXmJU70+huvt/qKoima
X-Gm-Gg: AZFdTZcQj4dfI2mquzUZGBg/Bl2BJDrp5nrQXuLFrIuyHSkgSq2uITHQCHDtRnLA6k1
	nTNOXxiuszW5xUUWrqcQhO9ycTluBlEWq4k4vtXKyEIkgLUTJICHyauECD0Kt+E5i49pkC9R1ho
	OXyCxKjNnXAyzfL8zOnoa0dkq90/Ll0qQbJAnU47fqBfZMYaxsxBgE9UG4jejO/8AylRLpGolJ5
	zMZ0eRSe3TDWt/D5JTalYhLUAQuYErlfdoKHrPn6BEu1zQRoYsAjH5+DWc3ZnHg6NGixUyqxdGb
	rTeBv7jw2LA2OHNy2pVgUMIa6XO0Vl45k5bEGHbPLkW73adgxw4BkoxDOFejyTs0szAgZIsvbQ2
	nwRdp7jEjAitLUkGyjCaanz1mU9IRxrcRxGZ3jFDFKQVWed4Q9JJF0jfGbnm0QLX53paYe51g60
	uuwLMS6OwetfufaFI7v3b2pKGJohzyf+hQ4MwI5MBbGeVcDXE8HvVJFrzB+TQmbPbDPJ433ffNF
	gWRtRZfqTXtmi70QjaXA+W4pXUeoItJ70gzZRmVQ4lolMJ2OecUelPWaMTFpE2MBCLm3bHLPEtD
	8va0w3htkOEj8Ki2a1Ban2RYmW9myRWXFniN0EWJq9o8JDQtmqhOzAZC4ASzywwFi4Rde89rbBl
	X8in/ZC7RKG0jxwgFM+H/zcUPhZPL/IX0xmHVAnPNbCFYaL+70HDFg+TdoICWVJQZIXg=
X-Received: by 2002:a17:903:40d1:b0:2e9:8505:5471 with SMTP id d9443c01a7336-2f771d4aa44mr12166795ad.7.1797929348182;
        Tue, 22 Dec 2026 00:49:08 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm33367725ad.56.2026.12.22.00.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:49:07 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio =?utf-8?q?P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 Jiaming Fan <fan.jiaming@hotmail.com>,
 Janis Edvarts Lacis <janislacis06@gmail.com>
Subject: Re: [PATCH v2] vhost/net: drop the second grace period from
 vhost_net_release()
In-Reply-To: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
References: <20261221-feat-vhost-net-release-gp-v2-1-b0a6a33e4d3e@linux.dev>
Date: Tue, 22 Dec 2026 16:49:03 +0800
Message-ID: <179792934347.1994702.709020907616466899@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Qiliang,

On Mon, Dec 21, 2026 at 09:10:10PM -0500, Qiliang Yuan wrote:
> V1 -> V2:
> - Say that vhost-net sets use_worker, which is what makes
>   vhost_dev_cleanup() wait for a grace period (Yaohan Li)
> - Note in vhost_workers_free() that vhost-net relies on its grace
>   period (Jiaming Fan)
> - Drop the Fixes tag, as this is an optimization, and cite
>   803b45f83129 in the message instead (Janis Edvarts Lacis)

Thanks for updating the commit message to document the use_worker
dependency, adding the cross-reference comment in vhost_workers_free(),
and sharing your experimental_zcopytx=1 + KASAN verification results
earlier on v1.  The v2 changes look clear and complete to me (I have not
independently re-tested v2).

Best regards,
Yaohan Li
