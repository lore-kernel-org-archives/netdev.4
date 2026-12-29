Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517120;
	b=Y/kpiKFaNWLA21aFVyHYQnDSC4NIeAN3f4WYTTYiid08ZfeFy647zHgI8n6OeOXgEOtM
	 LMsU3qwnrlpFaJUlKwJW4O6lt0Bf943s/axkGodeAGQVyYLu0JLmtgLT8C58Hoz1ibNmc
	 a3b4JmExLV+ry9SHgGJ8OOO4xxoAiMf5aiw+Ko7WVq//jD8LBzTzF6aF53iNlL/I2y2GK
	 oorIgDZ56nuzXOQmShRDuK0Q4M42dtsItEtmnoI5KYdgV7N4XAOwxrt96JyIt8Z/SefeK
	 mq5K7C2at27dlvRtqFmBfluMQV9lq7ze6pKLv39kZbp/3mI6UPy85zE3UtFU1UpConQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3QRA2SHd2sv9CX0aMoNWIQEaVMIW39Qpzt3/zyWw1w8=;
	b=vU4Y/EgPYxE5mI2Heozj1nzQyAuaPreaGxe1UeOpBQZ000g/V76n8I6bGCh+2jNvjt/4
	 sgkh0/+nUf1h6buDafqY+rCyIpjDlWOwhxR8DYwKuTBW++97FE2bQYiemjf+M03EBAJ9K
	 NTtb0Y7+iAU8dKMdBLcvBJ6/BH+1DUM5YYuPQk2Dtv078puHW5OtI3Qu4oKQbYAwgG288
	 wAbPL+aq+UFPQUGbFOzE8IyC8cra3qV4cgDhYpxamYVux+WManayrNjGh/kRIiZV4yVq7
	 zflIgOypIKi90MHM0adI40Fp5CHSUnppxZz9dGV+0fiMs1D/6v7p7sgTQzCXsWArvxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMA4qfa3;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1905606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 04:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1905606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kMA4qfa3
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b2f59de176so4087046b3a.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 20:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798517119; x=1799121919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3QRA2SHd2sv9CX0aMoNWIQEaVMIW39Qpzt3/zyWw1w8=;
        b=kMA4qfa38VmxgvN2WHDOzToknatRzHkJecTet+4eM7o+xrMSJK8BLJymOzi5jWRVfe
         Fi5zwbNN3gPJt7aCEGsmsZG0+aHj1vhh9M5B+LlMerP3oVZ3Er4sPNfTDkAUSNwx07m0
         48RH+IpQREdhAx/U+ujVzvgfigN+JCUpYe0lw/6y5ndoZqfUPS7AKK0OosNzI9zlAQ8v
         q2K14EmXDODnxGawwqOMDWQhnrWF0XwOo3E+2GdDqBQtgTKFec45T3ix4PgCXtysTXcz
         QzcvmYCi+Gux6VYynEYGktJKcX60blGN2xL/pcG7Rr0Dk+zU2kAto7DzuwxqDHDiWibk
         JPFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517119; x=1799121919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3QRA2SHd2sv9CX0aMoNWIQEaVMIW39Qpzt3/zyWw1w8=;
        b=VLFZaJK8i7G/q3CEvFQwB95JNOuKoJjfnxVfOnTgGhi5O2zI0B9HWaG7S95sE6Q1Ac
         LdvMfXUCnj9qo0wkiLDnLO0e8iLcCJ/U26wH9J/ULVNGRf2F+heD7eoDKPoCCQi/rk49
         oYHy3P0vdseyNNBPgvD1zKbTgUSgfXRWrvIRXhUOB+fgAWdkNajE+8p9U2Il+UVOyBUv
         xXaArnGOv0VlZR25qU81gsgZOYylXhaMGMWi0mBAHS0805TfaiaM+u5B1O9iTvqNGLqY
         XylLwxm1zNySQbHf5XrAIF5D53cT+CtZJiwbHVuydNJsNI/TLeAACcjFTGe71czFFrFC
         DOwA==
X-Forwarded-Encrypted: i=1; AL+hErHqfWlmu+DCjIp2qrbeBtOkVXBsYialnXeCE5QQmaYz0sVCl9Zwh772gYO13cRkpECAAn0+bbc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHARIZzYO19prwMFqT5/YcW7VECifihX2IfAsdu3Io+PFfH5t7Q
	6aQ2o6P7/M1dnmDBTnwf1Nn1IpJ5PQhvI7jplyP76WwbDSMxPEgoLexr
X-Gm-Gg: AZFdTZd8HwaGHVFfV+svsWD1pMO9OGeQXoq3Mltc7MLfRl+jiFnhJtrbbupoHYOOxiN
	TdjWA4fRo2HtwRcj3Vk0kjnhAFOFok+TVchJgXls2riJPSnL5tdU4px8b4vnHP+qLGWN3SApjy7
	wfg2geD8Oa6IvuG/AYET/l29llaqV96f6jW1VajF7YI55gHTGQlR8By2TD4RCuASSDw4VjOLNGL
	a7mFq41ZsA7wXHUKXBI3K7vmX8pYb/q07Esizh2TtOZlTYQdpvZVjM59DH7fdXjmiJhRLca49Te
	r4KLDfE4isJZ+HLz1kkAbYtrc7OVVBoM/tIWpSrTqKSOkNj0Ut6RzIqLi0ABVngbhdgirPbbEQZ
	ihcLN6BwPL+L+BDxhfk9MXogMNzFMv2yDtb9QtWcW/9JaJFdM7w1Nyv7xFYBn/lLD0Rw2SoYcY8
	xJGZ0P79Q34+7dRfxROmjkcWXcv1ywWOARK4Wm+s99mS6yvyc9jsrBbxynqn0TM5grxmRTYvO9W
	gvWAuBb7wyD1nrhCwvHN7NOZifwf5sL6zN9zn3JVG9rYJSxH8z+a0NkTd/VXNUBaY6w+CCSJ+1H
	DXUUhmQivd08Et3N8DOs+pwkiioPHEevHgENydHFqiPi5FEP9ZsgEB5EoGFjg5gLPBAJvpYEkRa
	yw63uGQ==
X-Received: by 2002:a05:6a00:3306:b0:8e3:8df6:2d82 with SMTP id d2e1a72fcca58-8f274e02533mr16474222b3a.27.1798517118764;
        Mon, 28 Dec 2026 20:05:18 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0efesm21222609b3a.56.2026.12.28.20.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:05:18 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Tue, 29 Dec 2026 12:05:12 +0800
Message-Id: <20261229040512.184927-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226155038.0c55e9a8@kernel.org>
References: <20261218060909.55086-1-xyangxi5@gmail.com> <20261226155038.0c55e9a8@kernel.org>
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

On Sat, Dec 26, 2026 at 03:50:38PM -0800, Jakub Kicinski wrote:
> Why is `_sync()` necessary here? At a glance the work will not request
> any meter if the hash table is empty.

Right, _sync() isn't needed on deletion (the meter walk and removal both
hold meter_stats_lock). The problem with just switching to
cancel_delayed_work() is that update_stats_cache() currently rearms
itself unconditionally, so a running worker can keep polling after the
count hits 0, and VF/meter paths touch qos_rate_limiters under different
locks.

I'll send v2 using cancel_delayed_work() and protecting
qos_rate_limiters and the workqueue start/stop/rearm under
qos_stats_lock.

Thanks,
Yangxi

