Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795879016;
	b=CKmsJV7hnN/jDtfoCfJCxCp5MZo+B1rEirGATox7wtfzOx6wW4cvuA+aFiP5ZKzj23y0
	 ZOK47E1hRZjer3EBgXbRjkBfHNDAaziR+GuWrvpE17E1wiRcKk2Ugrqk7bdOo8eQ31oES
	 +c3ORzRZ0hIkPTWW7mw5A/535eOyXw3LSYT9eq/uSlRzCy/kQQKB9+AEnp01aqK8+Gv+q
	 6hEd1xixDcSMYXxgnZBB2BtJzDouZMjCJpK8WHplIL17nDwfH77GPM+qlN7aU/+xLnZEE
	 dbwj9n3ulMFyFSBmcqS0HLiQwuaok/il7sff7Ro18vOgrIq4BQuk5en7XnUyIWAl+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795879016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4h7H8gUxe6ZRZN+7gY06DzLor7C8AIjaJx9A0BPZrIU=;
	b=UujEPOvjo7io2zldJRwJNA+s/1GwlCBXvYWNIU7F769c+4zhUifvWCZ5ZFe7xvirnAax
	 IwenPATjuODknfRUC1W+I1zlLqffd5Pi45ftD8iuDIrS29XMtavnZuORo8iXTcrdQMixz
	 URSur43g463TOfmvSIJMy+9Ix/XbhO7vwsp5ZsYuGr5yCnoZtFlsvXqQuFXgO/Aq6dMPU
	 GSMxY3g54RyVoPF9NsAyxw/F6b+32xhxehLaj9yzs6538nPJ3G7Q5/m5s3NLu3C71qpu5
	 tpnUy4/D/vtmwVE12If6Dq6q6j/RLWChUkbBquqMXYGre2zg6nmCglKDcMMVkMq3deA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EALP4owy;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F377606A334
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 15:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F377606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=EALP4owy
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so1604081366b.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 07:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795879014; x=1796483814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4h7H8gUxe6ZRZN+7gY06DzLor7C8AIjaJx9A0BPZrIU=;
        b=EALP4owy1KqCoKdxNYLpsJWDgDHO/tGfiS+5dRcS9QjUTAzWY9GS7AkL4uIp+ILcCd
         zJRI1YFrHY6CBNN0XebYDBprgWVpgL77UOj/u9Jlvo0BceNrVlLt8PJc8LGivGuYkDhZ
         gUSs1whRQK1Cgp57uzmNzCDH2fGzdUdkl0K8yugtNRkRg/cm6IuG0e86mz/VogPqd+z8
         xVE1XHCd3BQxkT/6ijsLV4nl6L36vGngEiSKdOCZbaelaozJgckuwilo6RrpTrOxqgVd
         0AouJz6pg8iMAv9ItqBbcGy+Zh6bI2cP1RU5zG0hIGPMy5U83aCTVDfUUrXePZZMU4X1
         q/pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795879014; x=1796483814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4h7H8gUxe6ZRZN+7gY06DzLor7C8AIjaJx9A0BPZrIU=;
        b=CMgICT9wVxV1k2+im9WSn6rodwBnVK9oX9MxykTrKHIh/y/1snOBB3qncch/EWGHhm
         fn0c2GceRcsuEAyZRpXj0wyO+0AyakD1n6Q675rGeOduUOFdcqwK4MWI5dnDHyqR+T7l
         UB8j93qp4Pk2iwmo6tQ4CzrfpMLQO+PYvYP4Vu5GnpV34mj1Pcp0AvohqNe214PxxpI4
         dMHVcsq31JiCz7rIavqwFjc5sndGc+ZovbIqbHyvpB2+ldFDkkOGdYHBHNDL18+rIgFR
         FeBRC54J16AhXqdgzmBvxowTJOWMMNVjSYYEJfDoEITZDgFVtXG62X8D1JARnGClIKt7
         N5dg==
X-Forwarded-Encrypted: i=1; AL+hErGXrnj4mfYnOT20VKvRpLb4aGFNi0oEdKwW/+EVrn/r6WdaIlcGtBADT93d7/UcSt5tph5y4X8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iu1JJ7vzN42YJAl+NLybCKwfaEhuaKCDwp3UfRh6Our0QGEPm
	GyG8CV6yjx/+jehRXgTQ4Gw/sAx+GmGJ+3H4k6pYEOP8cRhkHTHcqJA4u8LSnFThSA==
X-Gm-Gg: AZFdTZdyCnzT50jZIhvUnkAmBvW0HpzpQUnlnUZlAzCKw3kOgEnrVoT82FpGTnH88Ik
	Wfh7GxucK4SMHgyuqRD9aXvK0fLSOmtZQT/VDhhoQmuRO09LwfebNFEN3z9ASJHg2giLOEVLTgr
	KdbRfhJ972/btblldDaJS+bceIbS5OYD6dm7H2gTZcUrsUCYM0mlYr7L4Yd7jP0HoeSxuEf4ekW
	qXCu73qJku9MiyV0jlA21dutX2UWo86YQov6gLQRdj9KUktmjWwrFb/TjY0Oe7DkQk0cStk1pQ7
	41K0hbVjGHMrCqEQBUFJ2V9NmYGe5M0bpDj7yEggk/ZHdnkWx0AwNMUqZN/kHxZjsPYO1iOlb+k
	yypSrT3o5+m6J5LNryJvhzcSGVFKfzI0Nu6wax/Sl8XBOL6Q5nSIxSG0RidiqxWG2hrE/itl05e
	eBUzyvXxHqrU6C/xxb4ydNywoGlWDYFa80ZkxEAvP6Xr0duhqZgVlp/5B+lFUjwvO0iaT7difgA
	aRFb/lztX/WO57+UZFmanvia3B+6lZoMlXBJFTUfqjCwdtXotPcugMOHHQPtkj8NKdtQFxZKvCj
	q5aFCuGp51qiOlHU/urxvZjkJWzi1JEw/Z7fnMSZSei0gJWnzEMLQhsSX7VuUzQRbmDb8CdS8en
	EvZ1j/200c/mDXn4LsE4Hoaw2Jd/SykeoTTz1tZ8j6JaXmC5fdOsTUzTNeDF2Di2HH+gMUvNVe2
	ZqwSR0Cq15ONOwP+u9QtFUaCLN/QWb+PSUW0EUPb0fknqOhTK6VC7ixCWNhrx4J0zY/lhyHkdIC
	cF6u1KjHlETNaJrU2cQ1maOXcYqb7MsX/CAFOGJN3eE5pFXtCGalwQg1mJ9h3hHVO24ds5KhAjC
	jTMaeQFn+uKrOw==
X-Received: by 2002:a17:907:1184:b0:c46:8b87:c1f4 with SMTP id a640c23a62f3a-c513ab08b3bmr1497922866b.20.1795879014368;
        Sat, 28 Nov 2026 07:16:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66674sm981318866b.15.2026.11.28.07.16.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:16:53 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	razor@blackwall.org,
	idosch@nvidia.com,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Subject: Re: [PATCH net-next] net: dsa: report a deleted FDB entry as no longer offloaded
Date: Sat, 28 Nov 2026 16:16:42 +0100
Message-ID: <20261128151642.3100278-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179545589967.3135.15910184280641420924@kernel.org>
References: <20261122174434.975426-1-julius@bairaktaris.de> <179545589967.3135.15910184280641420924@kernel.org>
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

On Mon, 23 Nov 2026 17:44:59 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this report reach a different bridge than the one the deletion was
> for?

Yes. br_switchdev_event() looks up the port of orig_dev when the work
runs, and br_fdb_offloaded_set() matches only addr and vid, so a late
false report can clear the flag of an entry in another bridge, or of an
entry that another driver offloads after a roam. DSA cannot see either
case. Please drop this patch.

pw-bot: cr

Julius
