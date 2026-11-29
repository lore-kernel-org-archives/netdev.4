Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994482;
	b=n5yZ4zfKBYfSQMAexWwCQ3RGvR3RwFhwTJFgYcMkfvXdXQi8P4BfOiKDaDUFdkDUDhhF
	 s1ULMPe8Smyvwhq/BBm/vghpd6VHx70kocOX57UMzNRqj2XRZtoSQUYQgED+t+50fZ0Ar
	 4smjmJfXIg7xSq06wMhqpOE/deAjnC+7GIKL2wTaSyJB03ApLa5FHUhqPsuwA6CvcUGLx
	 dbd3L+YgWcSaVU8qY1JPkpHv39mK9anaQ8WbYvr73rwcz0VpowYe+LaZA4jLUEqUJejpf
	 7uby79EPFVWyOR6urKkBWEIkymZfQYgBUYGVRii1dQzdtcqXx+I3VIeTRryHSRa1o2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=60QjG4TufVWrp7Ged5gCJBumGUHocH1KG3bW9fj0XSY=;
	b=gm3HuxPp5dTAaxSYhq4pS1GrtiFJAjp31o9cdLcRiUldUP3XufAIqnukJZ0knFptzBmh
	 hLrzAkkkkcUAmuVObWuHvXjIu+v1aMi72hKRjRZDPkRoSy8JQazqQW7/fD8DUm4T5me8P
	 T/2katqWA0YmzYAGV+I7Ttj/BMDtf4UPw1nLf3CPTlD5fVi979WSTCMDbaoLn6gC6E1oe
	 NKPWlTmxsDU8gwT/+9XC7wl7rLgrtwoL6QJjAVBfZV8GHz4yd74UFLFP4rQ+3sUzGLarT
	 lm3W9pwCzHoyCYScpFvXHiaIo+7kYomY3oDoUsh48kO3SiTUCZwTCHdOVsHTr/XcQ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLln5BC3;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E06606A684
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E06606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SLln5BC3
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386cf1041cdso8426705eec.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:21:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795994481; x=1796599281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60QjG4TufVWrp7Ged5gCJBumGUHocH1KG3bW9fj0XSY=;
        b=SLln5BC3iOIZSFahxBg+mMbPksy8slHY0GG4nL+RbZltCbNjsbaK9jplaoqj3YuHvU
         LU3MnzM3wwE5VYNZ+x7NzbsUcymiM8DMN+bW48GOiTI9LNpwgJrN2jTk8rN4K3fOqq1+
         rpa85SIZwiKuAhU2T2WTnFiRObV2CZa8ywAM5H7XEWXreQvG76C4/7qdw5artgmjYo8D
         dMvimHP/ZZEGXs3qi0EeTwOk7SBcgZZj+mtHARh5+/6ukAP9osfFKAIa4TODA5sE533p
         spB5EYm9ESp70uy/y2WT1dKHBtVPvlsSaX0I+1RljMe8JvMmiI8dtFLjYqjXicZdxg5W
         Mzmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795994481; x=1796599281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=60QjG4TufVWrp7Ged5gCJBumGUHocH1KG3bW9fj0XSY=;
        b=WVQS4+qsr1P38TnsRpNi9ZKde+uGYJm1GNjo/aCxUmX02yxYYkNrDhE2IfIEhJwqFA
         tvQofQSvBm3061fHZDD2/4ztMWYYaCYMCHOx1eMbalyioqNN/aBoL333flcxMpuIL7TE
         YDjspZ4ofUOgf5HPH5kflBBOgX4BdkV21dFiNbvdo+Bbc6XpmwFUt7G6WYUTBYcwdxnV
         CRsBU93yuZHmVjrteAm3ElUOe8hzcd3XkHsipm0e9iL1iTgbGrjUYnM6NyDNUquUU+yW
         SJJSVl6ZjUwmBxqvu4RpxKadJfmvCSZrm6aoUTivKnbA1f9v4EknCfk40v8Z0yJWVlyp
         w6FQ==
X-Gm-Message-State: APuU4Z8athlU8Jn/fEGzgh6uV4iWWgzOe8aH0pbXNNiECmhkG2Gue68U
	HNS+ARhLSLQRQt2X8MK9kyfmvhf3QqmB6YlP86weMUnY1/L1PY+eK8s92WAemA==
X-Gm-Gg: AZFdTZc7UsBoOwT4YdqBw/DqMMzG6BUl5HK4M6Pa48AmFLZ7Y3FS0YRSNFfJ1DToAUo
	V2GglsDj7rEX9gCKImLKN6mK8/jn5fJqXJV1cESop8FvxI5A6lSvufq+niuAK4iklDXGX+WUi1T
	ZE9Kv3KgmaaKaVY6aMoT6RGUhwGwYC4jS99/2lRTme5oQhend1XMEFtKdRaaGXJm0EiJrryLdEH
	thiVl2vUjs1bWN0jkejpy1fa0WXPGlhP0bgGC5upZpae44/BmjYJThT/8hMWmE/RT/Bd0GtjmpE
	gpVYE8GQYO6U/FwF6gSBJpBEnLY7NDombUIUCqyU6C+JbOP1QmZedf3j45bhJ9g1vd9zwjhct2b
	ni5ws7iKqVt8WUAV8wB2mc3I6ohMRQt4hyaWwnk56KkWl7H0BIM/FUAXAD5+dw7ILUwO/in/f5L
	BO8V3doqGz7R0wqFNdIMYfJc9pOYToqoN+pFiq3c0BYJBioUVNwwDhpPqsHATjvguM39fx0WM6w
	kGsQqGkijLWIiQ3h9KPi+9dHcKSliynT7fJSWveaAA0i9Xe9xwdD5+ZXzd9LnYuR0N8PLvLfK5/
	oKYTL57t1K2rjE7dNclS7OjsQU+KXQFvnSgbjfKBoEdeTo5nW+qcMGgqcetan8BniVOn4W1GhPG
	peKC8o5PHwKj0008Ly/kdSzkDcFgH9jF/qn68AJ94Der/nQ==
X-Received: by 2002:a05:7301:d813:b0:386:8bd2:da35 with SMTP id 5a478bee46e88-3868bd2dbe9mr28893262eec.5.1795994480807;
        Sun, 29 Nov 2026 15:21:20 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm84846061eec.29.2026.11.29.15.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:21:20 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	David Ahern <dsahern@kernel.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 3/4] tc: actions: fail list and flush of an unknown action kind
Date: Sun, 29 Nov 2026 15:21:15 -0800
Message-ID: <20261129232116.3399352-4-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
References: <20261129232116.3399352-1-dave.seddon.ca@gmail.com>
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

Set ret to -1 on the "bad action" paths of tc_act_list_or_flush(),
which exit 0 today:

  # tc actions ls action nosuch
  bad action nosuch
  # echo $?
  0

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 tc/m_action.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tc/m_action.c b/tc/m_action.c
index bbc8e6a6..ee6d2aac 100644
--- a/tc/m_action.c
+++ b/tc/m_action.c
@@ -791,10 +791,12 @@ static int tc_act_list_or_flush(int *argc_p, char ***argv_p, int event)
 	a = get_action_kind(k);
 	if (a == NULL) {
 		fprintf(stderr, "bad action %s\n", k);
+		ret = -1;
 		goto bad_val;
 	}
 	if (strcmp(a->id, k) != 0) {
 		fprintf(stderr, "bad action %s\n", k);
+		ret = -1;
 		goto bad_val;
 	}
 	strncpy(k, *argv, sizeof(k) - 1);
-- 
2.56.0

