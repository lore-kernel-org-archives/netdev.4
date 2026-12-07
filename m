Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629897;
	b=Nb9Qqebmfoq92eSrm1TGgvCmrJ7HImUt6+G8uAKUVfZF/j4qspWKpAqlSI4QhlOz1AcE
	 ugaIX6i6TRZ4CLS2iWzjLnnn791n9KMZ9l9nB+Bh1+NPWcJ3WN0Y61/++ZKiNkXTZZpOT
	 2Uo/jGuDf+0hnzxbSJON/iubufxtssZIDQqPsen/fX/0HV95boDvP12/dsGuC7w5xubVG
	 K2VsS6JuBPyeSP1keV+piMwpJ/afJztckr/zxggLVb63ufiYtKrhxJlCSTQFL2dpSnCeN
	 HKiYo03rrTGSKc9D77P3yp7de/MTy8CWfWL5Sj5t1EnboBOLStaekSl4qkPmvX0+mog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629897;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=CIBPK2X05GrC2DHYHLlFVYIIN2a6W5x2nmU7tvVoejc=;
	b=Cw8RJ06Rp+NnBWWiAUHrX4CNJoHOXx8q1o31C1mMV85JLyEMegmvYc3OzMj7q/iZCFtc
	 2/OfzRYW8cG0qJu/+60aKvDBkNRixyRfBTT3KoAL5XefMAVkuwvJM79CWTNQthtFJkkUK
	 HjW0YLIcWo8TbALVifxbvqEqcdIvBOxq7rMMNfw8jKpxP6Iw4KUK2Vs1yRkDkLklFHCAd
	 YINQuww5ZVmT/4bexMRbjAC3ctuhD2KajIs8i8krQHmkOU7PduHmIzDlMvW7+dBT4T0Fi
	 FPCyCFUNij0GHzTxqBXPw/xHf1KWIbBfL6znayvKhk/D0IjauPTmR+wZMvammoCpT1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HOkVaFwg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65621606A324
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65621606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HOkVaFwg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629896;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CIBPK2X05GrC2DHYHLlFVYIIN2a6W5x2nmU7tvVoejc=;
	b=HOkVaFwgu8Ub+Sy2HQBbn/1TwxiH5ksoaNyGtQ5tmgiokQyejhBifdE0Dmb3M3a2WFnvRe
	TM6HNKpH7kR+bFYerUmR7+fwNPmMiP8SipH77WyvNdn0NiI94EKvJY2j8+4ysO8qtajjSH
	Rn6NMhjQi3l7ffAI7wZ0a8aTMpo7V8c=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-278-ag85SV2BOa6RREtFEIH6Hw-1; Mon,
 7 Dec 2026 07:51:32 +0000
X-MC-Unique: ag85SV2BOa6RREtFEIH6Hw-1
X-Mimecast-MFC-AGG-ID: ag85SV2BOa6RREtFEIH6Hw_1796629890
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7DD741802512;
	Mon,  7 Dec 2026 07:51:29 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9775018011F0;
	Mon,  7 Dec 2026 07:51:24 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	jani.nikula@intel.com,
	vadim.fedorenko@linux.dev,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	ivecera@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v6 06/14] selftests: dpll: add pin state tests
Date: Mon,  7 Dec 2026 08:51:02 +0100
Message-ID: <20261207075109.961071-3-poros@redhat.com>
In-Reply-To: <179631216737.3146.9610878079136648096@kernel.org>
References: <20261202153223.2725780-7-poros@redhat.com> <179631216737.3146.9610878079136648096@kernel.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Thank you for the review. The ice side is as you describe it. Offering
U.FL2 sets ICE_SMA2_DIR_EN, withdrawing it again does not clear the bit,
SMA2 is left as an output or inactive, and ice notifies the change of
the peer pin. The comments were wrong to say that the interface does not
show this. What the interface lacks is an attribute that names the pins
sharing an input, so the test cannot leave such a pin out before it
touches it.

v7 adds the comparison you suggest. Before its first set the state test
records the direction of every other pin of the devices the pin is
registered on, and whether that pin is disconnected there, and it
compares after the restore, or before it ends early on a refused set or
restore. A pin that differs fails the test and is named in the message.
A selectable pin and a connected one read the same in the comparison,
the automatic selection moves a pin between the two by itself. The test
still cannot put the partner back, nothing in the interface tells what
would, so the header keeps the warning not to point the script at a
device that must not be disturbed.

On the E810-T here the test picks CVL-SDP20 and the comparison covers
SMA1, SMA2, U.FL1 and U.FL2 on both devices, they come out unchanged.

