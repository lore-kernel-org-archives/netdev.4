Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795953802;
	b=EybovCgRsxrmIMWZAkVKtZpTmJcayDUwxNP97+yi9Wja79nJLmEJhvTo1axJ+paSpPJI
	 thn0K1sqdOnjfLhu2JiB8ZqdesxzXTKL5uzmO7FNPr4vYEMPLbVVnESQDf2IukaTDUmiv
	 VOHdTCtGJ07uphZBdJL0d17ODRG/rEI/tpqa710aErs92gjAJL/2ilmrtv+bHLBPWzW07
	 AhylDed0qhFC2VnVJXo39dHQlA74xNJ69LYOdWLSUlW95PXx6dQYY7USs8R0F2zY9OcKL
	 zLxT4oXcJbjKLfyXTulE2hdZed3/JAX9lMETrqdr+j0SYE0PX4OxlGIyuN64MoYgNZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795953802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
	b=eMG04tl5EG5iNIL1o44zLXU4s+qc4sfTp5wif0j782DYU1J0caHgAnQDCGvekIueC2oc
	 30s+XK3ILMOHZUKQs7ipid2aIF+bBotKHWd10fMgWx5FMf4jzBBUSGjhDIHGv5q56Jz3V
	 Hp+48ihiHW9irXMBn7ahbmOWuVq+GwTQ8H5rc265Q9wazR5f0ScNR+nu2h82tU6dp5v2S
	 Rw05F63jPbnl85nM1xq+5UT/OMVXcMz//TsAlxg72JienUCRtWQ1AjPHycv5uWHEbqsmv
	 d/F5I3loxs86ozJJTJ3gx+j0d/D+DdkhmWcPtELFaPLh96xXDhMGOg/7EKvLZw4C70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8vJMKTo;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E02606A323
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 12:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86E02606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8vJMKTo
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50c2be615dso74744766b.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 04:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795953801; x=1796558601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
        b=R8vJMKToCSxV+WcOsmoTAF9lHPtdJFpfga0tHejAbB0DOH5qd5jtrU+Slu1rDFTXUE
         ZZOofNNdQ7kY6cMorj5uASwAm82rztMQ/dfNSGm7jnEk0gr0htZfD2S8NGa7w28D5BW+
         eeDKITu3/SQwBxghtkqjOoYeoS/qe57bVn336IAIJBeS00uMRuZ87s420ltop5RvRFjr
         UBo1y0sVe1fUULz68RC13t/K1nYF4WHAeJVNJKvQJh52+zBQDyOKUoItuSjN2oA+lzDN
         E982mDd5j9JgHhImg5eNHePaml7gFT2KuzJmyx0nofASgw0i6kr0pFKSj87I9vzlQLEo
         9cDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795953801; x=1796558601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zn0I8c2jOsoP5Tasl+cCidUwvlhPXTKPdyO6L4TFarU=;
        b=04YlKBflFQjbpI20xhCqaURjhn2to3W09iST7ZxKWSLsWffYpz+0VRzkJoDbAOJh62
         7/C9WBkrLsdIW2WCAu7Fr5Beg2PGLhUNWRWA+qqBVqOHfrkxzxl2CNeZUyxJbJZTAdoQ
         lLnAHMSt7NqCrk1tCn5OhymLBbfNm5J6IGFS+Yk1pfbmMFeoKSE+hUheEpPtZn5DioNA
         Z7WyZOSGTYaAzaEgbl/2OJXN0/rn/Tf/GeuhVnE31QQk6LgIsy0do7gHZdsOqxTsKlpk
         N+zHDFAxP5EOWyQj99ujGxUyC7WTuo+IpARxXem/c4LQGFggG1iLWj+UwJoHHVW0RGQf
         8vSQ==
X-Forwarded-Encrypted: i=1; AL+hErHi1/o6mdOvMjKQguDfeq3XxWlZDASRWOmlr+IOskiHk+ZHxWUc3852NXn4+jGO6QSY8Z8mAXM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TQuxzlYurL0FFl/WvrJU6XidjC63DE9mr2eUDxrwOwo70W++D
	muIyR6xTZT7DDN7G8gVxA6zqGf1c0CA1qzEdgVoKZDQ5wP08k3vfBqhd
X-Gm-Gg: AZFdTZc+4oGVWJ1p8i4MpZYFbp8dtIj/pzOj/bnJvnUurIJkuR2zUZlHZS2bhUegA9q
	GJaYKUhABpQ6ur/5ruJP9lsrQTjz+BiLcwGis6qcmiW4gK3+UqA4wivDGphwqbVAaUNYKM7VaYX
	E6/kGGtOpfdgXJlPyHNuGHETSYezik8Q4KsSXkO1jiwJ8vBn/ja93ImU8vRlRyg8jteuRdyxvkB
	++PhD9KuT00pAGJRXFeha6WYhi9AmM80YFYOHA8GM5Hf70djoixPBqF4hypQU4VcQefrpIWGYC/
	xVU3wPiszE6pKgQxboNwJY0/k6U9JDNK8q8g+VY2UM85wYLQKl7wq37AiUuIguVR5yLGYfOpjiW
	9Dwz0AecdNCL56oXDpqKzcPJrh6bztNHw713jRailfSRKCNayF9BM5/PJDwxdV1m8m40VW49enX
	ONzk07k+mtMznPhdtBMDjSLIHkJnwY6DhKRd32aHF2u5Y4jr7rdAkLxwzytxaeDtccBAp+Wq2nK
	J2EQaCn98miqJMAvXpCnABKaL6CDTdrlOusGOh0lbKhVTBmELdxoYiHgtO1FO90VurIpytR8WTx
	xU2/qPQuVQZHZ9Yt4PHxt0XEbxXRRm1+OK+Pro1QJeJk8GGm2c+5Hlqs6ssyiFL8esEkVw==
X-Received: by 2002:a17:906:91c8:b0:c2e:3698:dbba with SMTP id a640c23a62f3a-c513a829d8cmr2146927266b.4.1795953800655;
        Sun, 29 Nov 2026 04:03:20 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.21.47])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec177sm1061043866b.72.2026.11.29.04.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 04:03:20 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: takano32@gmail.com
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	mchehab@kernel.org,
	aleksander.lobakin@intel.com,
	aleksandr.loktionov@intel.com,
	tudor.ambarus@linaro.org,
	bvanassche@acm.org
Subject: Re: [PATCH v2] docs: kdoc: fix struct_group_tagged() parsing regression
Date: Sun, 29 Nov 2026 13:03:07 +0100
Message-ID: <20261129120307.14359-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179527340172.2367332.3292077208678045371@gmail.com>
References: <179527340172.2367332.3292077208678045371@gmail.com>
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

Hi Takano,

Thanks for the review.
I already sent v3
https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/

On rendering: My plan is a follow-up after v3 lands
that keeps the fix localized to
struct_group_tagged members.
This also fixes the warning scope

Thanks,
Omokefe
