Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895481;
	b=oDmqOQqQsckZ+a4cQ10h6Lgc5Y0TjUCF9g/Gn0rCo9/6Omqmzc1+AJsrRWHwbTsxW4OV
	 tBQTb3Dwx2J/N77bZzJXbSwSh5eaSCxjKkZ/25GGvIKYAdTIEAYqM2j8tXtnTJLyQan7o
	 rNW6LUfUMDJ1kKGfxWwbe565kZwakOVfMQc/eyvTP0zwnDmmu71+d5YksSOPURs8VgTuU
	 2+AgwMtXs6S3cI2OqXUFNMFk6pN2LuWqes2YPihu6i2OjoqSXYcfAdcicd/BLum9XlYTe
	 Y7BxXaO7htwEKOrAeFzyVw+omLMDr7792khwyj/r/4RkQQxz3tRl+s9euJrR1F8wMtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895481;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=eCfzVGaS1ksMt/Ar1HBHjru3PVVoRYb+giuFVazSH5g=;
	b=ICh0PsvFGkCHUADHeQD+Rv23lszasS3rXqCgpjlVFt6s7tsawWXsFxJHWpd92bfuov3x
	 twT/GJvdBn+hO9zLOM1t7sMQEaD3Hb2uvz7kxRAtRyDp9wiTp7QdGhiWMdQ4ig/UPC3vg
	 0TQyjZ13OxhNM1cjyXy02PTi0BvF7vTHYBmunLVUgAeQdqXtgjCxrM0sN4MYT8boOggh5
	 oMWR5e30TLlljuRF1OeolVCjv2f+OOa5cgwuPCTtz12uuSCJw4tI39rjOwvBANGMMx9C2
	 OVV/SHApdn+UY+xNZqpyReepjNgnbSambq1DcFQBYx9RtoDt0DGTzKGwbOyUpvKYulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQVe3k+U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC24A606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQVe3k+U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CA21F000D9
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 23:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895481;
	bh=eCfzVGaS1ksMt/Ar1HBHjru3PVVoRYb+giuFVazSH5g=;
	h=Date:From:To:Subject;
	b=aQVe3k+U2qcbN2Ta8pDod14YVbpEhqkLBKUt1epbGvkXycqx0JUEyg7GEqLdtCNaP
	 YgGQ1vGFneL9uFLH8dOiCSXXZ+PTtNYUGjMFk8u3sNh3/xHgzSrhyam0XR5dVMy8/0
	 9Jbh85OaMuUUBHAXijcpJGYhIdhIXrKHq+nZQ/+W5ftB2eY7fK453/8RCJCZt/b4uS
	 x3YZEqazv6rNF0cMpUGkzknIBHJvBmXno/xnZGDudEAwC4AIAUBsLe3Mu00/dsnTTw
	 oGL2WIZmUQxXE84Ru9wNWOX+yprXdMgwL5v0g3IHMKb65oRVy/zHBpQIb3wzz3WLbq
	 cdmy1HgsNLtrw==
Date: Mon, 21 Dec 2026 15:24:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev@vger.kernel.org
Subject: [ANN] netdev development stats for 7.5
Message-ID: <20261221152440.30aeeab5@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

Preface
-------

As is tradition here are the development statistics based on mailing
list traffic on netdev@vger.

These stats are somewhat like LWN stats: https://lwn.net/Articles/1088776/
but more focused on mailing list participation. In particular "review
score" tries to capture the balance between reviewing other people's
code vs posting patches.

Previous 3 reports:
 - for 7.2:  https://lore.kernel.org/20260617115319.43a5942d@kernel.org
 - for 7.3:  https://lore.kernel.org/20260819114659.271292db@kernel.org
 - for 7.4:  https://lore.kernel.org/20261022135723.07412855@kernel.org

Stats
=3D=3D=3D=3D=3D

General
-------

Number of messages posted to the list increased by 42%, to a crazy 660
messages a day. We saw a 25% increase in the number of contributors.
netdev maintainers only averaged applying 27 commits a day, which is=20
a 17% drop. Our stats for this release may have been impacted by my=20
3 week absence.

42% of merged patches had a Fixes tag, increase of 4%.

Developer rankings
------------------

Top reviewers (cs):                  Top reviewers (msg):               =20
   1 (   ) [32] Jakub Kicinski          1 ( +1) [62] Andrew Lunn        =20
   2 ( +2) [26] Paolo Abeni             2 ( -1) [47] Jakub Kicinski     =20
   3 ( +7) [25] Willem de Bruijn        3 ( +4) [42] Willem de Bruijn   =20
   4 ( -1) [25] Andrew Lunn             4 ( +1) [37] Paolo Abeni        =20
   5 ( -3) [20] Simon Horman            5 ( -2) [33] Simon Horman       =20
   6 ( -1) [13] Eric Dumazet            6 ( -2) [24] Eric Dumazet       =20
   7 ( -1) [12] Ido Schimmel            7 ( +5) [22] Hangbin Liu        =20
   8 ( +1) [12] Hangbin Liu             8 ( -2) [19] Ido Schimmel       =20
   9 ( +2) [10] Kuniyuki Iwashima       9 ( -1) [16] Maxime Chevallier  =20
  10 ( +3) [10] Krzysztof Kozlowski    10 ( +1) [16] Kuniyuki Iwashima  =20
  11 ( -4) [ 9] Maxime Chevallier      11 ( +3) [16] Krzysztof Kozlowski=20
  12 (+11) [ 9] Alexei Starovoitov     12 (+17) [14] Alexei Starovoitov =20
  13 ( +2) [ 7] Daniel Machon          13 ( -4) [10] Nicolai Buchwitz   =20
  14 ( +5) [ 6] Jiayuan Chen           14 ( +7) [10] Daniel Machon      =20
  15 ( +5) [ 5] Matthieu Baerts        15 ( +4) [ 9] Matthieu Baerts    =20

Only minor movements. As always thanks a ton to all the code reviewers!

Top authors (cs):                    Top authors (msg):                 =20
   1 (   ) [8] Eric Dumazet             1 (+17) [64] Christian Brauner  =20
   2 ( +6) [7] Tariq Toukan             2 (+31) [34] Florian Fainelli   =20
   3 (***) [6] Stephen Hemminger        3 ( +8) [25] David Yang         =20
   4 (***) [6] Kyuwon Cho               4 (+12) [24] Jamal Hadi Salim   =20
   5 (***) [4] Yuanfu Xie               5 ( +7) [24] Christian Marangi (Ans=
uel)
   6 ( -2) [4] Wentao Liang             6 (+49) [20] Julius Bairaktaris =20
   7 (***) [4] Shawn Shao               7 (***) [19] Petr Oros          =20
   8 (+30) [4] David Yang               8 (***) [18] Stephen Hemminger  =20
   9 (***) [4] Piyus Kedia              9 ( -8) [17] Eric Dumazet       =20
  10 (***) [3] Kyle Zeng               10 (***) [16] Todd Freed         =20
  11 (***) [3] Daniel Machon           11 (***) [15] Leon Romanovsky    =20
  12 (+13) [3] Jiayuan Chen            12 (+30) [15] Omar Ramadan       =20
  13 (+32) [3] Julius Bairaktaris      13 (***) [15] Bj=C3=B6rn T=C3=B6pel =
       =20
  14 (***) [3] Cheng Yongkang          14 (-12) [15] Kuniyuki Iwashima  =20
  15 (+47) [3] Joas Antonio dos Santos 15 ( -1) [14] Josef Bacik        =20

Top scores (positive):               Top scores (negative):             =20
   1 ( +1) [435] Andrew Lunn            1 ( +9) [242] Christian Brauner =20
   2 ( -1) [407] Jakub Kicinski         2 ( +6) [ 95] David Yang        =20
   3 ( +4) [366] Willem de Bruijn       3 ( +4) [ 90] Christian Marangi (An=
suel)
   4 (   ) [358] Paolo Abeni            4 (***) [ 90] Florian Fainelli  =20
   5 ( -2) [270] Simon Horman           5 (+25) [ 76] Julius Bairaktaris=20
   6 ( -1) [164] Ido Schimmel           6 (***) [ 63] Todd Freed        =20
   7 ( +6) [144] Hangbin Liu            7 (***) [ 61] Petr Oros         =20
   8 ( +1) [138] Krzysztof Kozlowski    8 ( +9) [ 61] Jamal Hadi Salim  =20
   9 ( -3) [136] Eric Dumazet           9 (+16) [ 60] Omar Ramadan      =20
  10 ( +6) [116] Alexei Starovoitov    10 ( -4) [ 56] Josef Bacik       =20
  11 ( -1) [110] Maxime Chevallier     11 (***) [ 53] Fil Dunsky        =20
  12 (***) [ 93] Kuniyuki Iwashima     12 (+42) [ 46] Vikas Gupta       =20
  13 (+22) [ 65] Steffen Klassert      13 (***) [ 43] Bryam Vargas      =20
  14 ( +3) [ 58] Rob Herring           14 (***) [ 43] Antonio Quartulli =20
  15 ( +3) [ 58] Matthieu Baerts       15 (***) [ 40] Alexandre Cassen  =20

Top contributors to selftests:
   1 [  6] Eric Dumazet
   2 [  5] Ido Schimmel
   3 [  5] Kuniyuki Iwashima
   4 [  5] Stanislav Fomichev
   5 [  5] Maciej Fijalkowski
   6 [  4] Dimitri Daskalakis
   7 [  4] Yongjian Wang
   8 [  4] Sasha Levin
   9 [  3] Omokefe Emmanuel Onanaroghene
  10 [  3] Jingjing Xu=20

Company rankings
----------------

Top reviewers (cs):                  Top reviewers (msg):               =20
   1 (   ) [59] RedHat                  1 ( +1) [104] RedHat            =20
   2 (   ) [42] Meta                    2 ( -1) [ 76] Meta              =20
   3 ( +3) [42] Google                  3 ( +2) [ 75] Google            =20
   4 ( -1) [25] Andrew Lunn             4 ( -1) [ 62] Andrew Lunn       =20
   5 ( -1) [25] nVidia                  5 ( -1) [ 42] nVidia            =20
   6 ( +1) [16] Intel                   6 (   ) [ 35] Intel             =20
   7 ( -2) [13] Eric Dumazet            7 (   ) [ 24] Eric Dumazet      =20
   8 ( +2) [13] Linaro                  8 ( +2) [ 23] Kylin Software    =20
   9 (   ) [13] Kylin Software          9 (   ) [ 22] Linaro            =20
  10 ( -2) [12] Bootlin                10 ( -2) [ 21] Bootlin              =
     =20

Top authors (cs):                    Top authors (msg):                 =20
   1 (   ) [15] Google                  1 ( +7) [99] Microsoft          =20
   2 (   ) [13] Meta                    2 (   ) [92] Meta               =20
   3 ( +2) [12] nVidia                  3 ( +1) [81] nVidia             =20
   4 ( +9) [11] Microsoft               4 ( -3) [65] Google             =20
   5 (***) [11] China Mobile            5 ( +1) [61] RedHat             =20
   6 ( -2) [ 8] Eric Dumazet            6 ( +6) [60] Broadcom           =20
   7 ( -4) [ 8] Kylin Software          7 ( -2) [53] Qualcomm           =20
   8 ( -1) [ 7] RedHat                  8 ( -5) [49] Intel              =20
   9 ( -1) [ 6] Qualcomm                9 ( -2) [27] Kylin Software     =20
  10 (***) [ 6] Kyuwon Cho             10 (***) [26] China Mobile          =
  =20

Top scores (positive):               Top scores (negative):             =20
   1 (   ) [626] RedHat                 1 (   ) [309] Microsoft         =20
   2 ( +1) [435] Andrew Lunn            2 (+19) [149] Broadcom          =20
   3 (***) [373] Google                 3 ( +2) [117] Qualcomm          =20
   4 ( -2) [281] Meta                   4 ( +6) [ 95] David Yang        =20
   5 (   ) [136] Eric Dumazet           5 ( +4) [ 90] Christian Marangi (An=
suel)
   6 (   ) [132] Bootlin                6 (***) [ 86] China Mobile      =20
   7 ( +4) [101] Linaro                 7 (+22) [ 76] Julius Bairaktaris=20
   8 (***) [ 84] Kylin Software         8 ( +5) [ 68] Mojatatu          =20
   9 (***) [ 66] Intel                  9 (***) [ 61] Pengutronix       =20
  10 (***) [ 64] Secunet               10 (+14) [ 60] Blockcast         =20

Great to see companies which used to be in debt now on the positive
side: Bootlin (thanks Maxime!), Kylin (thanks Hangbin Liu!).

Broadcom is only getting deeper in debt, Florian's review work used
to balance out the rest of Broadcom, which is no longer the case.
China Mobile blesses us with a ton of fixes and no review help.
Last but not least data bears out my feeling that Mojatatu re-focused
on slop-generating fixes and not reviewing what others post.
--=20
Code: https://github.com/kuba-moo/ml-stat
Raw output: https://netdev.bots.linux.dev/ml-stats/stats-7.5
